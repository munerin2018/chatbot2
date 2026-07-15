// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、チャット画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/chat_screen.dart';

void main() {
  runApp(const ChatbotApp());
}

class ChatbotApp extends StatelessWidget {
  const ChatbotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'チャットボット',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const ChatScreen(),
    );
  }
}
