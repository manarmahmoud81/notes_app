// import 'dart:async';
// import 'package:floor/floor.dart';
// import 'package:notes_app/node_class.dart';
// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart' as sqflite;
//
// import 'note_dao.dart';
//
// part 'app_database.g.dart'; // الاسم لازم يكون مطابق للملف
//
// @Database(version: 2, entities: [NoteModel])
// abstract class NoteDatabase extends FloorDatabase {
//   NoteDao get noteDao;
//
//   static NoteDatabase? _instance;
//
//   static Future<NoteDatabase> getInstance() async {
//     if (_instance != null) return _instance!;
//
//     final dbPath = await sqflite.getDatabasesPath();
//     final path = join(dbPath, 'notes_database.db');
//
//     _instance = await $FloorNoteDatabase
//         .databaseBuilder(path)
//         .addMigrations([
//       Migration(1, 2, (database) async {
//         // إضافة الأعمدة الجديدة بدون فقدان البيانات
//         await database.execute(
//             'ALTER TABLE notes ADD COLUMN date TEXT DEFAULT ""');
//         await database.execute(
//             'ALTER TABLE notes ADD COLUMN latitude REAL');
//         await database.execute(
//             'ALTER TABLE notes ADD COLUMN longitude REAL');
//       }),
//     ])
//         .build();
//
//     return _instance!;
//   }
// }



//
// import 'dart:async';
// import 'package:floor/floor.dart';
// import 'package:notes_app/node_class.dart';
// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart' as sqflite;
//
// import 'db_helper.dart';
// import 'note_dao.dart';
// part 'app_database.g.dart';
//
// @Database(version: 2, entities: [NoteModel])
// abstract class NoteDatabase extends FloorDatabase {
//   NoteDao get noteDao;
//
//   static NoteDatabase? _instance;
//
//   static Future<NoteDatabase> getInstance() async {
//     if (_instance != null) return _instance!;
//
//     // 1️⃣ خد path بعد نسخ الـ DB من assets
//     final dbPath = await DbHelper.getDbPath();
//
//     // 2️⃣ افتح نفس الملف باستخدام Floor
//     _instance = await $FloorNoteDatabase
//         .databaseBuilder(dbPath)
//         .addMigrations([
//       Migration(1, 2, (database) async {
//         await database.execute(
//           'ALTER TABLE notes ADD COLUMN date TEXT DEFAULT ""',
//         );
//         await database.execute(
//           'ALTER TABLE notes ADD COLUMN latitude REAL',
//         );
//         await database.execute(
//           'ALTER TABLE notes ADD COLUMN longitude REAL',
//         );
//       }),
//     ])
//         .build();
//
//     return _instance!;
//   }
// }





import 'dart:async';
import 'package:floor/floor.dart';
import 'package:notes_app/node_class.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import 'db_helper.dart';
import 'note_dao.dart';
part 'app_database.g.dart';

@Database(version: 2, entities: [NoteModel])
abstract class NoteDatabase extends FloorDatabase {
  NoteDao get noteDao;

  // 🔹 Singleton instance
  static NoteDatabase? _instance;

  static Future<NoteDatabase> getInstance() async {
    if (_instance != null) return _instance!;

    // 1️⃣ احصل على path لقاعدة البيانات بعد نسخها من assets (لو عندك نسخة جاهزة)
    final dbPath = await DbHelper.getDbPath();

    // 2️⃣ افتح قاعدة البيانات باستخدام Floor مع الميجريشن من 1 → 2
    _instance = await $FloorNoteDatabase
        .databaseBuilder(dbPath)
        .addMigrations([
      Migration(1, 2, (database) async {
        // إضافة الأعمدة الجديدة لو مش موجودة
        await database.execute(
          'ALTER TABLE notes ADD COLUMN date TEXT DEFAULT ""',
        );
        await database.execute(
          'ALTER TABLE notes ADD COLUMN latitude REAL',
        );
        await database.execute(
          'ALTER TABLE notes ADD COLUMN longitude REAL',
        );
      }),
    ])
        .build();

    return _instance!;
  }
}
