import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter_application_1/database/notes.dart';
import 'package:path_provider/path_provider.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
part 'app_database.g.dart';

@DriftDatabase(tables: [Notes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  
  @override
  // TODO: implement schemaVersion
  int get schemaVersion => 1;

  Future<List<Note>> getNoteList() {
  print('=== Загружаем список заметок ===');
  return select(notes).get().then((notes) {
    print('Найдено заметок: ${notes.length}');
    for (var note in notes) {
      print(' - ${note.id}: ${note.title}');
    }
    return notes;
  }).catchError((error) {
    print('❌ Ошибка загрузки: $error');
    throw error;
  });
}

 Future<int> insertNote(NotesCompanion note) {
  print('=== Пытаемся сохранить заметку ===');
  print('Title: ${note.title.value}');
  print('Description: ${note.description.value}');
  print('CreatedAt: ${note.createdAt.value}');
  
  return into(notes).insert(note).then((id) {
    print('✅ Заметка сохранена с id: $id');
    return id;
  }).catchError((error) {
    print('❌ Ошибка сохранения: $error');
    throw error;
  });
}

  Future<int> updateNote(int id, NotesCompanion note) {
    return (update(notes)..where((t) => t.id.equals(id))).write(note);
  }

  Future<int> updateStatus(int id, NotesCompanion note){
    return (update(notes)..where((t) => t.id.equals(id))).write(note);
  }

  Future<int> deleteNote(int id) {
    return (delete(notes)..where((t) => t.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationCacheDirectory();
    final file = File(p.join(dbFolder.path, 'app.db'));
    return NativeDatabase(file); 
  });
}