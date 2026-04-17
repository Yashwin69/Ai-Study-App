import 'package:hive/hive.dart';
import '../models/note.dart';

class NoteDatabase {
  static const String boxName = 'notes_box';

  // Initialize Hive and register the Note adapter
  static Future<void> init() async {
    Hive.registerAdapter(NoteAdapter());
    await Hive.openBox<Note>(boxName);
  }

  // Get the notes box
  static Box<Note> get _box => Hive.box<Note>(boxName);

  // Add a new note to the database
  static Future<void> addNote(Note note) async {
    await _box.put(note.id, note);
  }

  // Delete a note by its id
  static Future<void> deleteNote(String id) async {
    await _box.delete(id);
  }

  // Get all notes sorted by createdAt descending (newest first)
  static List<Note> getAllNotes() {
    final notes = _box.values.toList();
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }
}
