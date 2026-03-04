import 'package:flutter/material.dart';
import 'package:flutter_application_1/database/app_database.dart';
import 'package:flutter_application_1/database/note_repository.dart';
import 'package:flutter_application_1/home/homepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AppDatabase _database = AppDatabase();

  MyApp({super.key});




  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Заметки',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePage(
        repository: NoteRepositoryImpl(_database), // передаем репозиторий
      ),
    );
  }

}