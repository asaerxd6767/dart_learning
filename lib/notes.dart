class Note {
  final int id;
  final String title;
  final String content;

  Note({required this.id, required this.title, required this.content});

  @override
  String toString() => 'Note(id: $id, title: $title, content: $content)';
}

abstract class NoteDatabase {
  List<Note> getAllNotes();
  Note? getNoteById(int id);
  void saveNote(Note note);
  void deleteNote(int id);
}

class FakeNoteDatabase implements NoteDatabase {
  final List<Note> _mockNotes = [
    Note(id: 1, title: 'Buy Milk', content: 'Go to the store and buy 2 liters of milk'),
    Note(id: 2, title: 'Dart Study', content: 'Learn about interfaces and mixins'),
    Note(id: 3, title: 'Gym', content: 'Leg day today!'),
  ];

  @override
  List<Note> getAllNotes() {
    return _mockNotes;
  }

  @override
  Note? getNoteById(int id) {
    try {
      return _mockNotes.firstWhere((note) => note.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  void saveNote(Note note) {
    print('Saving note: ${note.title}');
    _mockNotes.add(note);
  }

  @override
  void deleteNote(int id) {
    print('Deleting note with id: $id');
    _mockNotes.removeWhere((note) => note.id == id);
  }
}
