// =============================================================
// chat_screen.dart
// チャットボット本体（画面・会話）。
//   ・入力した文に、ルールベースでボットが返答
//   ・吹き出しで会話を表示
//   （外部API不使用・完全オフライン）
// 応答計算は logic.dart に分けています。
// =============================================================

import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';

// 会話の1メッセージ
class Message {
  final String text;
  final bool fromUser; // ユーザー発言なら true
  const Message(this.text, this.fromUser);
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Random _random = Random();
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<Message> _messages = [
    const Message('こんにちは！わたしはオフラインのチャットボットです。話しかけてね😊', false),
  ];

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(Message(text, true)); // ユーザー発言
      _messages.add(Message(respond(text, _random), false)); // ボット応答
      _input.clear();
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('チャットボット')),
      body: Column(
        children: [
          // オフライン明記のお断り
          Container(
            width: double.infinity,
            color: Colors.amber.shade100,
            padding: const EdgeInsets.all(8),
            child: const Text(
              '※ 外部AI・ネットには接続しません。決まったルールで返答する練習用ボットです。',
              style: TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(child: _buildMessages()),
          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildMessages() {
    return ListView.builder(
      controller: _scroll,
      padding: const EdgeInsets.all(12),
      itemCount: _messages.length,
      itemBuilder: (_, i) {
        final m = _messages[i];
        return Align(
          alignment: m.fromUser ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            constraints: const BoxConstraints(maxWidth: 280),
            decoration: BoxDecoration(
              color: m.fromUser ? Colors.green.shade100 : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(m.text, style: const TextStyle(fontSize: 16)),
          ),
        );
      },
    );
  }

  Widget _buildInput() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _input,
              decoration: const InputDecoration(
                hintText: 'メッセージを入力',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onSubmitted: (_) => _send(),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: _send,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            ),
            child: const Text('送信'),
          ),
        ],
      ),
    );
  }
}
