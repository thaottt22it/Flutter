// lib/widgets/chat_input_field.dart

// Comment explaining the purpose of this file.
// This file defines the widget for the text input field and send button
// at the bottom of the chat screen.

import 'package:flutter/material.dart';

class ChatInputField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSendPressed;

  const ChatInputField({
    super.key,
    required this.controller,
    required this.onSendPressed,
  });

  @override
  Widget build(BuildContext context) {
    // A container to provide padding and decoration for the input field area
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 32,
            color: Color(0x08000000),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // The main text field for user input
            Expanded(
              child: TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: "Type a message",
                  border: InputBorder.none,
                ),
              ),
            ),
            // The send button
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: onSendPressed,
            ),
          ],
        ),
      ),
    );
  }
}
