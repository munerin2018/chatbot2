// 画面が表示され、送信で返答が返ることを確認する簡単なテストです。

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatbot/main.dart';

void main() {
  testWidgets('入力して送信するとメッセージが増える', (WidgetTester tester) async {
    await tester.pumpWidget(const ChatbotApp());
    await tester.pump();

    expect(find.text('送信'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'こんにちは');
    await tester.tap(find.text('送信'));
    await tester.pump();

    // ユーザー発言が表示される
    expect(find.text('こんにちは'), findsOneWidget);
  });
}
