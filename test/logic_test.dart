// ロジック（logic.dart）の自動テストです。

import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:chatbot/app/logic.dart';

void main() {
  group('キーワード一致', () {
    test('挨拶に反応する', () {
      final r = respond('こんにちは！', Random(1));
      expect(r.isNotEmpty, isTrue);
      // 挨拶ルールの返答のいずれか
      expect(rules.first.replies.contains(r), isTrue);
    });

    test('名前を聞くルールに反応', () {
      final rule = rules.firstWhere((x) => x.keywords.contains('名前'));
      final r = respond('あなたの名前は？', Random(0));
      expect(rule.replies.contains(r), isTrue);
    });

    test('matchesRule はキーワードを含めば true', () {
      const rule = Rule(['天気'], ['...']);
      expect(matchesRule('今日の天気は？', rule), isTrue);
      expect(matchesRule('こんにちは', rule), isFalse);
    });
  });

  group('フォールバック', () {
    test('空入力には促しを返す', () {
      expect(respond('   ', Random(1)), 'なにか話しかけてね！');
    });
    test('該当なしでも何か返す', () {
      final r = respond('xyz123 未知の言葉', Random(1));
      expect(r.isNotEmpty, isTrue);
    });
  });
}
