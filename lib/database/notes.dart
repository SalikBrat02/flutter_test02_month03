
import 'package:drift/drift.dart';

class Notes extends Table{
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get createdAt => text()();
}