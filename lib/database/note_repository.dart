

import 'package:flutter_application_1/database/app_database.dart';

import 'package:flutter_application_1/database/app_database.dart';

abstract class NoteRepository {
  Future<List<Note>> getList();
  Future<int> insertNote(NotesCompanion note);  // добавляем
  Future<int> deleteNote(int id);               // добавляем
  Future<int> updateNote(int id, NotesCompanion note); // если нужно
  Future<int> updateStatus(int id, NotesCompanion note); // если нужно
}

class NoteRepositoryImpl implements NoteRepository {
  final AppDatabase db;

  NoteRepositoryImpl(this.db);

  @override
  Future<List<Note>> getList() {
    print('📁 Репозиторий: запрашиваем список');
    return db.getNoteList();
  }

  @override
  Future<int> insertNote(NotesCompanion note) {
    print('📁 Репозиторий: сохраняем заметку');
    return db.insertNote(note);
  }

  @override
  Future<int> deleteNote(int id) {
    print('📁 Репозиторий: удаляем заметку $id');
    return db.deleteNote(id);
  }

  @override
  Future<int> updateNote(int id, NotesCompanion note) => db.updateNote(id, note);

  @override
  Future<int> updateStatus(int id, NotesCompanion note) => db.updateStatus(id, note);
}