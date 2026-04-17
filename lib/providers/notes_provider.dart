import 'package:flutter/foundation.dart';
import '../database/note_database.dart';
import '../models/note.dart';

class NotesProvider extends ChangeNotifier {
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  NotesProvider() {
    loadNotes();
  }

  // Load all notes from database and notify listeners
  void loadNotes() {
    _notes = NoteDatabase.getAllNotes();
    notifyListeners();
  }

  // Add a new note to database and reload
  Future<void> addNote(Note note) async {
    await NoteDatabase.addNote(note);
    loadNotes();
  }

  // Delete a note by id and reload
  Future<void> deleteNote(String id) async {
    await NoteDatabase.deleteNote(id);
    loadNotes();
  }
}
