import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/podcast_match_apply.dart';

void main() {
  String comment(Object data) => '<!-- podcast-match decisions: ${base64.encode(utf8.encode(jsonEncode(data)))} -->';

  test('the decisions of an open review are read back from its text', () {
    final episodes = [
      {
        'podcast': 'chai-ba-banafsheh',
        'guid': 'g1',
        'poems': ['/asad/veysoramin/sh45'],
        'reason': 'نام بخش',
      },
      {'podcast': 'dastaminophen', 'guid': 'g2', 'skip': true, 'reason': 'trailer'},
    ];
    final body = 'Episodes matched…\n\n### Matched or skipped (2)\n- …\n\n${comment({'episodes': episodes})}';
    expect(jsonDecode(pendingDecisions(body)), {'episodes': episodes});
  });

  test('a text without decisions, or with broken ones, gives none', () {
    const none = '{"episodes":[]}';
    expect(pendingDecisions(''), none);
    expect(pendingDecisions('Check the matches, then merge'), none);
    expect(pendingDecisions('<!-- podcast-match decisions: AAAA -->'), none);
    expect(pendingDecisions(comment(['x'])), none);
    expect(pendingDecisions(comment({'episodes': 'x'})), none);
  });

  test('entries that are not decisions are dropped', () {
    final body = comment({
      'episodes': [
        'x',
        3,
        {'podcast': 'p', 'guid': 'g', 'skip': true},
      ],
    });
    expect(jsonDecode(pendingDecisions(body)), {
      'episodes': [
        {'podcast': 'p', 'guid': 'g', 'skip': true},
      ],
    });
  });
}
