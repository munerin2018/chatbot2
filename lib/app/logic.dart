// =============================================================
// logic.dart
// チャットボットの応答ロジック（純粋なロジック）。
//   ・入力文に含まれるキーワードを見て、決まった返答を選ぶ
//   （外部API・ネット接続は使わない、完全オフラインのルールベース）
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'dart:math';

// 1つの応答ルール。
//   keywords … この語のどれかが入力に含まれたら反応する
//   replies  … 返答の候補（複数あればランダムに1つ選ぶ）
class Rule {
  final List<String> keywords;
  final List<String> replies;
  const Rule(this.keywords, this.replies);
}

// 応答ルールの一覧（上から順にマッチを調べる）。
const List<Rule> rules = [
  Rule(['こんにちは', 'こんばんは', 'おはよう', 'やあ', 'はじめまして'],
      ['こんにちは！お話ししましょう😊', 'やあ！今日はどんな一日でしたか？']),
  Rule(['名前', 'なまえ', 'だれ', '誰'],
      ['わたしはルールベースのチャットボットです。', 'ボットくんと呼んでください！']),
  Rule(['天気', 'てんき', '雨', '晴れ'],
      ['ごめんね、ネットには繋がっていないので天気は分かりません☔', '窓の外を見てみてね！']),
  Rule(['ありがとう', 'thanks', 'サンキュー'],
      ['どういたしまして！', 'お役に立てたなら嬉しいです😊']),
  Rule(['すごい', 'かわいい', '好き', 'おもしろい'],
      ['えへへ、ありがとう！', 'そう言ってもらえると嬉しいな🎵']),
  Rule(['つかれた', '疲れた', 'ねむい', '眠い', 'しんどい'],
      ['無理せず休んでね🍵', 'お疲れさま。ひと息つきましょう。']),
  Rule(['好きな食べ物', '食べ物', 'たべもの', 'ごはん'],
      ['データは食べられないけど…プリンに憧れます🍮', 'みんなは何が好きなのかな？']),
  Rule(['さようなら', 'バイバイ', 'またね', 'おやすみ'],
      ['またお話ししようね！👋', 'おやすみなさい🌙']),
];

// 入力 input から、最初にマッチしたルールの返答を返す。
// どれにもマッチしなければ、あいづち（フォールバック）を返す。
// random で返答候補の選択を固定でき、テストしやすくしている。
String respond(String input, Random random) {
  final text = input.trim();
  if (text.isEmpty) return 'なにか話しかけてね！';

  for (final rule in rules) {
    if (matchesRule(text, rule)) {
      return rule.replies[random.nextInt(rule.replies.length)];
    }
  }
  // フォールバック（あいづち）
  const fallback = [
    'なるほど〜。もう少し聞かせて？',
    'ふむふむ。それでそれで？',
    'おもしろいね！',
    'そうなんだ。わたしはルールベースだから難しい話は苦手かも😅',
  ];
  return fallback[random.nextInt(fallback.length)];
}

// 入力 text が rule のキーワードのどれかを含むか。
bool matchesRule(String text, Rule rule) {
  for (final k in rule.keywords) {
    if (text.contains(k)) return true;
  }
  return false;
}
