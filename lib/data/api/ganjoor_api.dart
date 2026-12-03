import 'dart:collection';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:xml/xml.dart';

import '../../core/net/api_client.dart' show kSemanticBase;
import '../../core/net/http_cache.dart';
import '../../core/net/request_pool.dart';
import 'dto/book.dart';
import 'dto/cat.dart';
import 'dto/extras.dart';
import 'dto/literary.dart';
import 'dto/people.dart';
import 'dto/poem.dart';
import 'dto/poet.dart';
import 'dto/recitation.dart';
import 'dto/semantic.dart';
import 'ganjoor_static.dart';
import '../packs/pack_catalog.dart';

/// Typed, cached access to api.ganjoor.net. Never use /api/ganjoor/page (≈513 KB).
///
/// Reference tables that are the same for everyone are read from Ganjoor's static data copy
/// ([staticCopy]) when one is given, sparing Ganjoor's server; the API answers when it fails.
class GanjoorApi {
  GanjoorApi({required this._dio, required this._cache, RequestPool? pool, this.staticCopy})
    : _pool = pool ?? RequestPool(4);

  final Dio _dio;
  final HttpCache _cache;
  final RequestPool _pool;
  final GanjoorStatic? staticCopy;

  /// [fromCopy] when there is a static copy and it answers; otherwise [live].
  Future<T> _copyFirst<T>(Future<T> Function(GanjoorStatic s) fromCopy, Future<T> Function() live) async {
    final s = staticCopy;
    if (s != null) {
      try {
        return await fromCopy(s);
      } catch (_) {
        // The copy is unreachable or lacks the item: ask Ganjoor.
      }
    }
    return live();
  }

  static const _day = Duration(days: 1);
  static const _week = Duration(days: 7);
  static const _month = Duration(days: 30);

  /// verseDetails must be true or `verses` comes back null.
  static const poemFlags = {
    'catInfo': 'true',
    'catPoems': 'false',
    'rhymes': 'true',
    'recitations': 'true',
    // Images and songs come with the poem (a few KB): the page shows their panels only when
    // there is something in them, without asking again. Comments stay out (often 100+ KB).
    'images': 'true',
    'songs': 'true',
    'comments': 'false',
    'verseDetails': 'true',
    'navigation': 'true',
    'relatedpoems': 'false',
  };

  Future<List<Century>> centuries() async {
    final list = jsonDecode(await _get('/api/ganjoor/centuries', const {}, _day)) as List;
    return [for (final c in list) Century.fromJson(c as Map<String, dynamic>)];
  }

  Future<PoetCat> poet(int id) async =>
      PoetCat.fromJson(_map(await _get('/api/ganjoor/poet/$id', const {'catPoems': 'true'}, _week)));

  Future<PoetCat> cat(int id) async => PoetCat.fromJson(
    _map(await _get('/api/ganjoor/cat/$id', const {'poems': 'true', 'mainSections': 'false'}, _week)),
  );

  Future<Poem> poem(int id) async => Poem.fromJson(_map(await _get('/api/ganjoor/poem/$id', poemFlags, _week)));

  /// Verse timings for a recitation; XML fallback when the JSON endpoint fails.
  Future<List<SyncPoint>> recitationSync(int id) async {
    try {
      return parseSyncJson(await _get('/api/audio/verses/$id', const {}, _month));
    } catch (_) {
      return parseSyncXml(await _get('/api/audio/file/$id.xml', const {}, _month));
    }
  }

  /// One page of every published recitation of the poems directly in [catId] (not recursive), by poem.
  /// Not cached: each row carries its poem's text, and pages are read only to plan a download.
  Future<List<Recitation>> catRecitationsPage(int catId, int page, {int size = 200}) => _pool.run(() async {
    final r = await _dio.get<String>(
      '/api/audio/published',
      queryParameters: {'PageNumber': '$page', 'PageSize': '$size', 'catId': '$catId'},
    );
    return [for (final j in jsonDecode(r.data!) as List) Recitation.fromJson(j as Map<String, dynamic>)];
  });

  /// Top recitation of each poem directly in [catId] (not recursive).
  Future<List<Recitation>> catTopRecitations(int catId) async => [
    for (final r in jsonDecode(await _get('/api/audio/cattop1/$catId', const {}, _week)) as List)
      Recitation.fromJson(r as Map<String, dynamic>),
  ];

  /// Ganjoor's official list of downloadable per-poet packs.
  Future<List<PackInfo>> packCatalog() async => parsePackCatalog(await _get(kPackCatalogUrl, const {}, _day));

  /// Online poem search (not cached: results and the paging header change with the index).
  /// [textTypes] is the server's bitmask of the kinds of line searched: 1 classical verse, 2 prose,
  /// 4 free verse; 7 is all of them.
  Future<({List<Map<String, dynamic>> poems, int total, bool hasNext})> searchPoems(
    String term, {
    int? poetId,
    Set<int> exclude = const {},
    int page = 1,
    int pageSize = 20,
    int textTypes = 7,
  }) async {
    final r = await _pool.run(
      () => _dio.get<String>(
        '/api/ganjoor/poems/search',
        queryParameters: {
          'term': term,
          'poetId': '${poetId ?? 0}',
          'catId': '0',
          'PageNumber': '$page',
          'PageSize': '$pageSize',
          // Poets left out of the results: one `e` per poet (the server ignores `e=2,7`).
          if (exclude.isNotEmpty) 'e': [for (final id in exclude) '$id'],
          if (textTypes != 7) 't': '$textTypes',
        },
        options: Options(listFormat: ListFormat.multi),
      ),
    );
    final list = [for (final p in jsonDecode(r.data!) as List) p as Map<String, dynamic>];
    final paging = jsonDecode(r.headers.value('paging-headers') ?? '{}') as Map<String, dynamic>;
    return (
      poems: list,
      total: (paging['totalCount'] as int?) ?? list.length,
      hasNext: (paging['hasNextPage'] as bool?) ?? false,
    );
  }

  // ---- M4 extras: each panel is one lean, lazily-fetched endpoint. ----

  /// Uncached GET (random results, paged lists whose header we need).
  /// Ganjoor's semantic search service (the site's «جستجوی معنایی» button). Online only:
  /// the question is embedded on Ganjoor's server. [global] turns off the poet/book guess.
  Future<SemanticResult> semanticSearch(String query, {bool global = false, int topK = 20}) async {
    final r = await _pool.run(
      () => _dio.post<String>(
        '$kSemanticBase/api/ganjoor/search/semantic',
        data: {'query': query, 'topK': topK, 'disableScopeDetection': global},
        options: Options(contentType: Headers.jsonContentType, receiveTimeout: const Duration(seconds: 45)),
      ),
    );
    return SemanticResult.fromJson(_map(r.data!));
  }

  /// Tells Ganjoor which result was opened, as its own site does, so it can tune the search.
  /// Fire-and-forget: carries only the search's id, the poem and its rank.
  Future<void> semanticClick({required int logId, required int poemId, required int rank}) async {
    try {
      await _dio.post<String>(
        '$kSemanticBase/api/ganjoor/search/semantic/click',
        data: {'logId': logId, 'poemId': poemId, 'rank': rank},
        options: Options(contentType: Headers.jsonContentType),
      );
    } catch (_) {}
  }

  Future<Response<String>> _fresh(String path, Map<String, String> query) =>
      _pool.run(() => _dio.get<String>(path, queryParameters: query));

  static const _leanFlags = {
    'catInfo': 'false',
    'catPoems': 'false',
    'rhymes': 'false',
    'recitations': 'false',
    'images': 'false',
    'songs': 'false',
    'comments': 'false',
    'verseDetails': 'false',
    'navigation': 'false',
    'relatedpoems': 'false',
  };

  Future<Poem> faal() async => Poem.fromJson(_map((await _fresh('/api/ganjoor/hafez/faal', const {})).data!));

  Future<Poem> randomPoem({int? poetId}) async =>
      Poem.fromJson(_map((await _fresh('/api/ganjoor/poem/random', {'poetId': '${poetId ?? 0}'})).data!));

  /// The home-page bookshelf («قفسهٔ کتاب‌ها»).
  Future<List<Book>> bookCatalog() async => [
    for (final b in jsonDecode(await _get('/api/ganjoor/book-catalog', const {}, _week)) as List)
      Book.fromJson(b as Map<String, dynamic>),
  ];

  /// «منابع کاغذی» of a poet: the manuscripts and printed editions Ganjoor lists for the
  /// poet's root category (sub-categories have none).
  Future<List<PaperSource>> paperSources(int rootCatId) =>
      _list('/api/ganjoor/cat/$rootCatId/papersources', const {}, _month, PaperSource.fromJson);

  Future<List<Rhythm>> rhythms() async => [
    for (final r in jsonDecode(await _get('/api/ganjoor/rhythms', const {}, _week)) as List)
      Rhythm.fromJson(r as Map<String, dynamic>),
  ];

  /// Poets with any literary-device tags; tags are fetched only for their poems.
  Future<Set<int>> literaryPoets() async => {
    for (final p
        in (_map(await _get('/api/ganjoor/literary/stats/overview', const {'includePoets': 'true'}, _day))['poets']
                as List? ??
            const []))
      if (((p as Map)['tagCount'] as int? ?? 0) > 0) p['poetId'] as int,
  };

  /// The devices and their roles (cached a month); [refresh] asks Ganjoor now, keeping the
  /// cached list if that fails. Without [refresh], the static copy is read first.
  Future<List<LiteraryDevice>> literaryDevices({bool refresh = false}) {
    Future<List<LiteraryDevice>> live() =>
        _list('/api/ganjoor/literary/devices', const {}, refresh ? Duration.zero : _month, LiteraryDevice.fromJson);
    return refresh ? live() : _copyFirst((s) => s.literaryDevices(), live);
  }

  Future<List<LiteraryTag>> literaryTags(int poemId) => _copyFirst(
    (s) => s.literaryTags(poemId),
    () => _list('/api/ganjoor/literary/poem/$poemId/tags', const {}, _week, LiteraryTag.fromJson),
  );

  /// «بسامد واژگان» of a poet or section: all words, and distinct ones.
  Future<({int total, int unique})> wordSums(int catId) async {
    final j = _map(await _get('/api/ganjoor/wordsums/$catId', const {}, _month));
    return (total: (j['totalWordCount'] as int?) ?? 0, unique: (j['uniqueWordCount'] as int?) ?? 0);
  }

  /// Words by frequency in a poet or section; with [term], the words starting with it.
  Future<List<WordCount>> wordCounts(int catId, {String term = '', int page = 1, int pageSize = 30}) => _list(
    '/api/ganjoor/wordcounts/$catId',
    {if (term.isNotEmpty) 'term': term, 'PageNumber': '$page', 'PageSize': '$pageSize'},
    _month,
    WordCount.fromJson,
  );

  Future<List<T>> _list<T>(
    String path,
    Map<String, String> q,
    Duration ttl,
    T Function(Map<String, dynamic>) f,
  ) async => [for (final e in jsonDecode(await _get(path, q, ttl)) as List) f(e as Map<String, dynamic>)];

  /// «نامبردگان»: a person's kin and ties, with up to three evidence couplets each.
  Future<PersonRelations> personRelations(int id) async =>
      PersonRelations.fromJson(_map(await _get('/api/people/$id/relations', const {'evidenceLimit': '3'}, _month)));

  /// Couplets of the Shahnameh tagged with a person.
  Future<List<TaggedPoem>> personPoems(int id) =>
      _list('/api/people/$id/poems', const {'catId': '33'}, _month, TaggedPoem.fromJson);

  /// Place tags of one book section (the response also carries every person tag — 0.3–0.8 MB).
  /// The static copy has every place tag in one small file.
  Future<List<PlaceTag>> catPlaceTags(int catId) => _copyFirst(
    (s) => s.catPlaceTags(catId),
    () async => [
      for (final t in jsonDecode(await _get('/api/ganjoor/cat/$catId/geotag', const {}, _month)) as List)
        if ((t as Map)['locationId'] case final int loc)
          PlaceTag(poemId: t['poemId'] as int, coupletIndex: (t['coupletIndex'] as int?) ?? 0, locationId: loc),
    ],
  );

  /// The book's story sections (Ganjoor category ids) in which a person takes part.
  Future<List<int>> personPresence(int id) async {
    final j = _map(await _get('/api/people/$id/presence', const {'masterCatId': '33'}, _week));
    final columns = [for (final c in (j['columns'] as List? ?? const [])) (c as Map)['catId'] as int];
    for (final p in (j['people'] as List? ?? const [])) {
      if ((p as Map)['id'] == id) return [for (final i in p['columns'] as List) columns[i as int]];
    }
    return const [];
  }

  /// The people and places tagged in one poem.
  Future<List<PoemTag>> poemTags(int poemId) =>
      _list('/api/ganjoor/poem/$poemId/geotag', const {}, _week, PoemTag.fromJson);

  Future<List<GanjLocation>> locations() =>
      _copyFirst((s) => s.locations(), () => _list('/api/locations', const {}, _month, GanjLocation.fromJson));

  Future<List<PoemImage>> images(int poemId) =>
      _list('/api/ganjoor/poem/$poemId/images', const {}, _week, PoemImage.fromJson);

  Future<List<Song>> songs(int poemId) =>
      _list('/api/ganjoor/poem/$poemId/songs', const {'approved': 'true', 'trackType': '-1'}, _week, Song.fromJson);

  Future<List<Comment>> comments(int poemId) =>
      _list('/api/ganjoor/poem/$poemId/comments', const {}, _day, Comment.fromJson);

  Future<List<Quoted>> quoteds(int poemId) =>
      _list('/api/ganjoor/poem/$poemId/quoteds', const {}, _week, Quoted.fromJson);

  Future<List<Related>> related(int poemId, int sectionIndex) => _list(
    '/api/ganjoor/section/$poemId/$sectionIndex/related',
    const {'skip': '0', 'itemsCount': '20'},
    _week,
    Related.fromJson,
  );

  Future<({List<PoemHit> poems, int total, bool hasNext})> similar({
    required String metre,
    String? rhyme,
    int page = 1,
    int pageSize = 20,
  }) async {
    final r = await _fresh('/api/ganjoor/poems/similar', {
      'metre': metre,
      if (rhyme != null && rhyme.isNotEmpty) 'rhyme': rhyme,
      'PageNumber': '$page',
      'PageSize': '$pageSize',
    });
    final list = [for (final p in jsonDecode(r.data!) as List) PoemHit.fromJson(p as Map<String, dynamic>)];
    final paging = jsonDecode(r.headers.value('paging-headers') ?? '{}') as Map<String, dynamic>;
    return (
      poems: list,
      total: (paging['totalCount'] as int?) ?? list.length,
      hasNext: (paging['hasNextPage'] as bool?) ?? false,
    );
  }

  /// Site path (e.g. "/hafez/ghazal/sh1") → poem id, for links that carry only a url.
  Future<int> poemIdForUrl(String url) async =>
      _map(await _get('/api/ganjoor/poem', {'url': url, ..._leanFlags}, _week))['id'] as int;

  Future<String> _get(String path, Map<String, String> query, Duration ttl) {
    final key = Uri(path: path, queryParameters: query.isEmpty ? null : SplayTreeMap.of(query)).toString();
    return _cache.fetch(
      key,
      ttl,
      () => _pool.run(() async {
        final xml = path.endsWith('.xml');
        final r = await _dio.get<String>(
          path,
          queryParameters: query,
          // i.ganjoor.net answers 406 to a JSON-only Accept for non-JSON files.
          options: xml ? Options(headers: {'Accept': '*/*'}) : null,
        );
        final body = r.data!;
        // Validate before caching so a captive-portal page or truncated body is never stored.
        if (xml) {
          // A captive-portal page is HTML: require well-formed XML whose root isn't <html>.
          if (XmlDocument.parse(body).rootElement.name.local.toLowerCase() == 'html') {
            throw const FormatException('not XML');
          }
        } else {
          jsonDecode(body);
        }
        return body;
      }),
    );
  }
}

Map<String, dynamic> _map(String body) => jsonDecode(body) as Map<String, dynamic>;
