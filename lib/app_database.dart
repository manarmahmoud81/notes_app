import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import 'node_class.dart';
import 'note_dao.dart';

part 'app_database.g.dart';

@Database(version: 1, entities: [NoteModel])
abstract class NoteDatabase extends FloorDatabase {
  NoteDao get noteDao;

  static NoteDatabase? _database;

  static Future<NoteDatabase> getInstance() async {
    if (_database != null) return _database!;

    _database = await $FloorNoteDatabase
        .databaseBuilder('notes_database.db')
        .build();

    return _database!;
  }
}
