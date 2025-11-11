// lib/widgets/message_bubble.dart

// Comment explaining the purpose of this file.
// This file defines the widget for displaying a single chat message bubble,
// with different styles for sent and received messages.

import 'package:flutter/material.dart';
import '../models/message.dart';
import 'package:intl/intl.dart';

class MessageBubble extends StatelessWidget {
  final Message message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    // A row to hold the avatar and the message content
    return Row(
      // Align messages to the right if they are from the current user (isMe), otherwise to the left
      mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!message.isMe) ...[
          // Display avatar for the sender if the message is not from the current user
          const CircleAvatar(
            child: Icon(Icons.person),
          ),
          const SizedBox(width: 8),
        ],
        // A column to stack the message bubble and the timestamp
        Column(
          crossAxisAlignment: message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            // Container for the message bubble itself
            Container(
              decoration: BoxDecoration(
                // Different colors for sent and received messages
                color: message.isMe ? Colors.blue[100] : Colors.grey[300],
                // Rounded corners for the message bubble
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Text(
                message.text,
                style: const TextStyle(color: Colors.black),
              ),
            ),
            // Display the timestamp below the message bubble
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                // Format the timestamp to a readable format
                DateFormat('hh:mm a').format(message.timestamp),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
