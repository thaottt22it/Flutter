// lib/models/message.dart

// Comment explaining the purpose of this file.
// This file defines the data model for a single chat message.

class Message {
  final String sender;
  final String text;
  final DateTime timestamp;
  final bool isMe;

  Message({
    required this.sender,
    required this.text,
    required this.timestamp,
    required this.isMe,
  });
}
