// lib/widgets/empty_state.dart

import 'package:flutter/material.dart';

// A widget to display when there are no notes.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.note_add, size: 100, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            'No notes yet. Tap the + button to add one!',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
