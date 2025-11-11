// lib/screens/chat_screen.dart

// Comment explaining the purpose of this file.
// This file defines the main chat screen, which displays a list of messages
// and includes an input field for sending new messages.

import 'package:flutter/material.dart';
import '../models/message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input_field.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Message> _messages = [
    Message(sender: 'User', text: 'Hello!', timestamp: DateTime.now(), isMe: false),
    Message(sender: 'Me', text: 'Hi there!', timestamp: DateTime.now(), isMe: true),
  ];

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _messages.add(
          Message(
            sender: 'Me', 
            text: _controller.text, 
            timestamp: DateTime.now(), 
            isMe: true,
          ),
        );
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat')),
      body: Column(
        children: [
          // Use Expanded to make the ListView take up all available space
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) => MessageBubble(message: _messages[index]),
            ),
          ),
          // The input field at the bottom
          ChatInputField(
            controller: _controller,
            onSendPressed: _sendMessage,
          ),
        ],
      ),
    );
  }
}
