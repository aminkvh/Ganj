import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/text/persian_normalize.dart';
import '../../core/theme/ganj_colors.dart';
import '../../data/api/dto/poet.dart';
import '../../data/providers.dart';
import 'search_service.dart';
import '../settings/settings_controller.dart';
import '../../l10n/l10n.dart';
import '../../core/text/content_en.dart';
import '../../data/api/dto/semantic.dart';
import 'semantic_results.dart';

/// Search poems by words (optionally within one poet; installed packs answer offline), or by
/// meaning through Ganjoor's semantic search (online).
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key, this.poetId, this.meaning = false, this.query});

  final int? poetId;

  /// Start in "by meaning" mode.
  final bool meaning;

  /// Run this search straight away (e.g. Enter in the home search box).
  final String? query;

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _field = TextEditingController();
  late int? _poetId = widget.poetId;
  final _hits = <SearchHit>[];
  String? _term;
  int _page = 1;
  bool _loading = false;
  bool _hasMore = false;
  bool _offline = false;
  int _total = 0;
  bool _totalKnown = true;

  /// The results match only with sound-alike letters swapped (installed poems only).
  bool _soundAlike = false;
  TextKind _kind = TextKind.all;

  /// Only the newest request may update the list.
  int _request = 0;

  late bool _meaning = widget.meaning;
  Future<SemanticResult>? _semantic;
  bool _global = false;

  @override
  void initState() {
    super.initState();
    final q = widget.query?.trim() ?? '';
    if (q.isNotEmpty) {
      _field.text = q;
      WidgetsBinding.instance.addPostFrameCallback((_) => _submit());
    }
  }

  void _submit() => _meaning ? _askMeaning() : _run();

  void _askMeaning({bool global = false}) {
    final q = _field.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _global = global;
      // ignore(): the results widget reports a failure; it must not also surface as uncaught.
      _semantic = ref.read(ganjoorApiProvider).semanticSearch(q, global: global)..ignore();
    });
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _run({bool more = false}) async {
    final term = more ? _term : _field.text.trim();
    if (term == null || term.isEmpty) return;
    setState(() {
      _loading = true;
      if (!more) {
        _hits.clear();
        _page = 1;
        _term = term;
      }
    });
    final page = more ? _page + 1 : 1;
    final request = ++_request;
    // Left-out poets only matter when searching all of them.
    final exclude = _poetId == null ? ref.read(settingsProvider).excludedPoets : const <int>{};
    try {
      final r = await ref
          .read(searchServiceProvider)
          .search(term, poetId: _poetId, exclude: exclude, page: page, soundAlike: more && _soundAlike, kind: _kind);
      if (!mounted || request != _request) return;
      final seen = {for (final h in _hits) h.poemId};
      setState(() {
        _hits.addAll(r.hits.where((h) => seen.add(h.poemId)));
        _page = page;
        _hasMore = r.hasMore;
        _offline = r.offline;
        _total = r.total;
        _totalKnown = r.totalKnown;
        _soundAlike = r.soundAlike;
      });
    } finally {
      if (mounted && request == _request) setState(() => _loading = false);
    }
  }

  /// «حذف آثار این شاعر از نتایج»: remembered until the reader brings the poet back.
  void _setExcluded(Set<int> ids) {
    ref.read(settingsProvider.notifier).setExcludedPoets(ids);
    if (_term != null) _run();
  }

  List<Poet> _poets() {
    final seen = <int>{};
    final all = [
      for (final c in ref.watch(centuriesProvider).value ?? const <Century>[])
        for (final p in c.poets)
          if (seen.add(p.id)) p,
    ]..sort((a, b) => a.nickname.compareTo(b.nickname));
    return all;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ganj;
    final poets = _poets();
    final excluded = ref.watch(settingsProvider.select((s) => s.excludedPoets));
    String poetName(int id) => localPoet(id, poets.where((p) => p.id == id).firstOrNull?.nickname ?? '$id');
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          key: const ValueKey('search-field'),
          controller: _field,
          autofocus: true,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: _meaning ? context.l10n.meaningHint : context.l10n.searchPoems,
            border: InputBorder.none,
          ),
          onSubmitted: (_) => _submit(),
        ),
        actions: [IconButton(tooltip: context.l10n.search, icon: const Icon(Icons.search), onPressed: _submit)],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SegmentedButton<bool>(
              key: const ValueKey('search-mode'),
              segments: [
                ButtonSegment(value: false, label: Text(context.l10n.searchWords), icon: const Icon(Icons.text_fields)),
                ButtonSegment(
                  value: true,
                  label: Text(context.l10n.searchMeaning),
                  icon: const Icon(Icons.psychology_alt),
                ),
              ],
              selected: {_meaning},
              onSelectionChanged: (v) {
                setState(() => _meaning = v.first);
                if (_field.text.trim().isNotEmpty) _submit();
              },
            ),
          ),
        ),
      ),
      body: _meaning
          ? (_semantic == null
                ? const SizedBox.shrink()
                : SemanticResults(future: _semantic!, global: _global, onSearchAll: () => _askMeaning(global: true)))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(context.l10n.poetLabel, style: TextStyle(color: c.muted)),
                      Expanded(
                        child: DropdownButton<int?>(
                          key: const ValueKey('poet-picker'),
                          isExpanded: true,
                          value: poets.any((p) => p.id == _poetId) ? _poetId : null,
                          items: [
                            DropdownMenuItem<int?>(value: null, child: Text(context.l10n.allPoets)),
                            for (final p in poets)
                              DropdownMenuItem<int?>(value: p.id, child: Text(localPoet(p.id, p.nickname))),
                          ],
                          onChanged: (v) {
                            setState(() => _poetId = v);
                            if (_term != null) _run();
                          },
                        ),
                      ),
                      // «گونهٔ متن»: verse, prose or free verse only. Kept for this visit to the screen.
                      PopupMenuButton<TextKind>(
                        key: const ValueKey('text-kind'),
                        tooltip: context.l10n.textKind,
                        icon: Icon(Icons.filter_list, color: _kind == TextKind.all ? c.muted : c.gold),
                        initialValue: _kind,
                        onSelected: (v) {
                          setState(() => _kind = v);
                          if (_term != null) _run();
                        },
                        itemBuilder: (context) => [
                          for (final (kind, label) in [
                            (TextKind.all, context.l10n.textKindAll),
                            (TextKind.verse, context.l10n.textKindVerse),
                            (TextKind.prose, context.l10n.textKindProse),
                            (TextKind.free, context.l10n.textKindFree),
                          ])
                            CheckedPopupMenuItem(
                              key: ValueKey('text-kind-${kind.name}'),
                              value: kind,
                              checked: kind == _kind,
                              child: Text(label),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (_poetId == null && excluded.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(context.l10n.excludedPoets, style: TextStyle(color: c.muted, fontSize: 12)),
                        for (final id in excluded)
                          InputChip(
                            key: ValueKey('excluded-$id'),
                            visualDensity: VisualDensity.compact,
                            label: Text(poetName(id), style: const TextStyle(fontSize: 12)),
                            deleteIcon: const Icon(Icons.close, size: 16),
                            onDeleted: () => _setExcluded({...excluded}..remove(id)),
                          ),
                      ],
                    ),
                  ),
                if (_offline)
                  Container(
                    width: double.infinity,
                    color: c.goldLight,
                    padding: const EdgeInsets.all(8),
                    child: Text(context.l10n.offlineResults, textAlign: TextAlign.center),
                  ),
                if (_term == null)
                  Padding(
                    key: const ValueKey('meaning-tip'),
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                    child: Text(
                      context.l10n.meaningTip,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: c.muted, height: 1.8),
                    ),
                  ),
                if (_term != null && !_loading && _hits.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Text(context.l10n.nothingFound),
                        if (!_offline)
                          TextButton.icon(
                            key: const ValueKey('try-meaning'),
                            icon: const Icon(Icons.psychology_alt),
                            label: Text(context.l10n.searchByMeaningInstead),
                            onPressed: () {
                              setState(() => _meaning = true);
                              _submit();
                            },
                          ),
                      ],
                    ),
                  ),
                if (_soundAlike && _hits.isNotEmpty)
                  Padding(
                    key: const ValueKey('sound-alike-note'),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: Text(
                      context.l10n.soundAlikeNote(_term ?? ''),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: c.muted, fontSize: 12),
                    ),
                  ),
                if (_hits.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      // Offline we only know this page's matches; say so instead of a precise-looking number.
                      context.l10n.resultCount(
                        '${localDigits(_totalKnown ? _total : _hits.length)}${!_totalKnown && _hasMore ? '+' : ''}',
                      ),
                      style: TextStyle(color: c.muted, fontSize: 12),
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _hits.length + 1,
                    itemBuilder: (context, i) {
                      if (i == _hits.length) {
                        if (_loading) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        if (!_hasMore) return const SizedBox(height: 24);
                        return Center(
                          child: TextButton(onPressed: () => _run(more: true), child: Text(context.l10n.moreResults)),
                        );
                      }
                      final h = _hits[i];
                      return ListTile(
                        key: ValueKey('hit-${h.poemId}'),
                        title: Text(h.snippet, maxLines: 2, overflow: TextOverflow.ellipsis),
                        subtitle: Text(localPath('${h.poetName} » ${h.poemTitle}'), style: TextStyle(color: c.muted)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (h.local) Icon(Icons.offline_pin, color: c.gold, size: 18),
                            if (_poetId == null)
                              if (h.poetId case final poet?)
                                IconButton(
                                  key: ValueKey('exclude-${h.poemId}'),
                                  tooltip: context.l10n.excludePoet,
                                  visualDensity: VisualDensity.compact,
                                  icon: Icon(Icons.person_off_outlined, color: c.muted, size: 18),
                                  onPressed: () => _setExcluded({...excluded, poet}),
                                ),
                          ],
                        ),
                        onTap: () => context.push('/poem/${h.poemId}'),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
