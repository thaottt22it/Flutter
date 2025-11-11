// lib/providers/note_provider.dart

import 'package:flutter/material.dart';
import '../models/note.dart';

// Manages the state of the notes using ChangeNotifier.
class NoteProvider with ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> get notes => _notes;

  void addNote(String title, String content) {
    final newNote = Note(
      id: DateTime.now().toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );
    _notes.add(newNote);
    notifyListeners();
  }

  void updateNote(String id, String newTitle, String newContent) {
    final noteIndex = _notes.indexWhere((note) => note.id == id);
    if (noteIndex >= 0) {
      _notes[noteIndex].title = newTitle;
      _notes[noteIndex].content = newContent;
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }
}
