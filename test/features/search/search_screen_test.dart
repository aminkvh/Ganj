import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ganj/core/net/api_client.dart';
import 'package:ganj/core/net/http_cache.dart';
import 'package:ganj/data/api/ganjoor_api.dart';
import 'package:ganj/data/db/app_db.dart';
import 'package:ganj/data/providers.dart';
import 'package:ganj/features/search/search_screen.dart';
import 'package:ganj/features/search/search_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/fake_adapter.dart';
import '../../support/fixture_repository.dart';
import '../../support/test_app.dart';

class FakeSearch implements SearchService {
  FakeSearch(this.result);

  SearchPage result;

  /// Per-term responses held until completed (slow network).
  final slow = <String, Completer<SearchPage>>{};
  final calls = <(String, int?, int)>[];
  final excludes = <Set<int>>[];

  /// soundAlike of each call.
  final spellings = <bool>[];
  final kinds = <TextKind>[];

  @override
  Future<SearchPage> search(
    String term, {
    int? poetId,
    Set<int> exclude = const {},
    int page = 1,
    bool soundAlike = false,
    TextKind kind = TextKind.all,
  }) async {
    kinds.add(kind);
    calls.add((term, poetId, page));
    spellings.add(soundAlike);
    excludes.add(exclude);
    final gate = slow[term];
    if (gate != null) return gate.future;
    return result;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

const hit = SearchHit(
  poemId: 2130,
  poemTitle: 'غزل شمارهٔ ۱',
  poetName: 'حافظ',
  snippet: 'اَلا یا اَیُّهَا السّاقی',
  local: true,
  poetId: 2,
);
const hit2 = SearchHit(
  poemId: 2073,
  poemTitle: 'رباعی شمارهٔ ۲۳',
  poetName: 'حافظ',
  snippet: 'ز ساقی کوثر پرس',
  local: false,
  poetId: 2,
);

void main() {
  Future<FakeSearch> pump(WidgetTester tester, SearchPage page) async {
    final fake = FakeSearch(page);
    final prefs = await mockPrefs();
    await tester.pumpWidget(
      testApp(
        const SearchScreen(),
        prefs: prefs,
        repo: FixtureRepository(),
        overrides: [
          searchServiceProvider.overrideWithValue(fake),
          // Meaning search, when a test switches to it, answers at once (offline) instead of the network.
          ganjoorApiProvider.overrideWithValue(
            GanjoorApi(
              dio: createDio(adapter: FakeAdapter({})..offline = true),
              cache: HttpCache(AppDb(NativeDatabase.memory())),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    return fake;
  }

  Future<void> submit(WidgetTester tester, String q) async {
    await tester.enterText(find.byKey(const ValueKey('search-field')), q);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
  }

  testWidgets('shows hits with poet and poem, local ones marked offline', (tester) async {
    final fake = await pump(tester, const SearchPage([hit, hit2], total: 2));
    await submit(tester, 'ساقی');
    expect(fake.calls.single.$1, 'ساقی');
    expect(find.byKey(const ValueKey('hit-2130')), findsOneWidget);
    expect(find.byKey(const ValueKey('hit-2073')), findsOneWidget);
    expect(find.textContaining('حافظ » غزل شمارهٔ ۱'), findsOneWidget);
    expect(find.byIcon(Icons.offline_pin), findsOneWidget);
  });

  testWidgets('offline results show a banner', (tester) async {
    await pump(tester, const SearchPage([hit], total: 1, offline: true));
    await submit(tester, 'ساقی');
    expect(find.textContaining('آفلاین'), findsOneWidget);
  });

  testWidgets('no results message', (tester) async {
    await pump(tester, const SearchPage([]));
    await submit(tester, 'ناموجود');
    expect(find.text('چیزی یافت نشد'), findsOneWidget);
  });

  testWidgets('before searching, a tip about searching by meaning', (tester) async {
    await pump(tester, const SearchPage([]));
    expect(find.byKey(const ValueKey('meaning-tip')), findsOneWidget);
    await submit(tester, 'ساقی');
    expect(find.byKey(const ValueKey('meaning-tip')), findsNothing);
  });

  testWidgets('nothing found offers searching by meaning instead', (tester) async {
    await pump(tester, const SearchPage([]));
    await submit(tester, 'ناموجود');
    await tester.tap(find.byKey(const ValueKey('try-meaning')));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    expect(find.text('به زبان خودتان بپرسید؛ مثلاً: شعری دربارهٔ بی‌وفایی دنیا'), findsOneWidget);
  });

  testWidgets('sound-alike results say so, and more pages keep the spelling', (tester) async {
    final fake = await pump(tester, const SearchPage([hit], total: 30, hasMore: true, soundAlike: true));
    await submit(tester, 'ساغی');
    expect(find.byKey(const ValueKey('sound-alike-note')), findsOneWidget);
    expect(find.textContaining('«ساغی»'), findsOneWidget);
    await tester.tap(find.text('نتایج بیشتر'));
    await tester.pumpAndSettle();
    expect(fake.spellings.first, isFalse);
    expect(fake.spellings.last, isTrue);
  });

  testWidgets('load more requests the next page', (tester) async {
    final fake = await pump(tester, const SearchPage([hit], total: 40, hasMore: true));
    await submit(tester, 'ساقی');
    fake.result = const SearchPage([hit2], total: 40);
    await tester.tap(find.text('نتایج بیشتر'));
    await tester.pumpAndSettle();
    expect(fake.calls.last.$3, 2);
    expect(find.byKey(const ValueKey('hit-2073')), findsOneWidget);
    expect(find.byKey(const ValueKey('hit-2130')), findsOneWidget);
  });

  testWidgets('a slow earlier search does not overwrite a newer one', (tester) async {
    final fake = await pump(tester, const SearchPage([hit2], total: 1));
    final first = fake.slow['ساقی'] = Completer<SearchPage>();
    await tester.enterText(find.byKey(const ValueKey('search-field')), 'ساقی');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump(); // first request still in flight (spinner showing)
    await submit(tester, 'کوثر');
    first.complete(const SearchPage([hit], total: 1));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hit-2073')), findsOneWidget);
    expect(find.byKey(const ValueKey('hit-2130')), findsNothing);
  });

  testWidgets('an offline count that is not exact shows a plus', (tester) async {
    await pump(tester, const SearchPage([hit], total: 1, hasMore: true, offline: true, totalKnown: false));
    await submit(tester, 'ساقی');
    expect(find.text('۱+ نتیجه'), findsOneWidget);
  });

  testWidgets('kind of text: choosing prose reruns the search in prose only, and more pages keep it', (tester) async {
    final fake = await pump(tester, const SearchPage([hit], total: 30, hasMore: true));
    await submit(tester, 'ساقی');
    expect(fake.kinds.last, TextKind.all);
    await tester.tap(find.byKey(const ValueKey('text-kind')));
    await tester.pumpAndSettle();
    expect(find.text('شعر سنتی'), findsOneWidget);
    expect(find.text('شعر نیمایی و آزاد'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('text-kind-prose')));
    await tester.pumpAndSettle();
    expect(fake.kinds.last, TextKind.prose);
    expect(fake.calls.last, ('ساقی', null, 1));
    await tester.tap(find.text('نتایج بیشتر'));
    await tester.pumpAndSettle();
    expect(fake.kinds.last, TextKind.prose);
    expect(fake.calls.last.$3, 2);
  });

  testWidgets('leaving a poet out: a chip appears, the search reruns without them, the chip brings them back', (
    tester,
  ) async {
    final fake = await pump(tester, const SearchPage([hit, hit2], total: 2));
    await submit(tester, 'ساقی');
    expect(fake.excludes.last, isEmpty);
    await tester.tap(find.byKey(const ValueKey('exclude-2130')));
    await tester.pumpAndSettle();
    expect(fake.excludes.last, {2});
    expect(find.byKey(const ValueKey('excluded-2')), findsOneWidget);
    expect(find.text('حافظ'), findsOneWidget);
    // Remembered for the next search screen.
    expect((await SharedPreferences.getInstance()).getStringList('excludedPoets'), ['2']);
    await tester.tap(find.descendant(of: find.byKey(const ValueKey('excluded-2')), matching: find.byIcon(Icons.close)));
    await tester.pumpAndSettle();
    expect(fake.excludes.last, isEmpty);
    expect(find.byKey(const ValueKey('excluded-2')), findsNothing);
  });
}
