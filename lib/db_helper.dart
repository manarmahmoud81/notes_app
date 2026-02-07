import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static const _dbName = 'notes_database.db';

  static Future<String> _getDbPath() async {
    final databasesPath = await getDatabasesPath();
    return join(databasesPath, _dbName);
  }

  static Future<void> copyDbFromAssetsIfNeeded() async {
    final path = await _getDbPath();

    // لو الداتا بيز موجودة خلاص → ما نعملش حاجة
    final exists = await databaseExists(path);
    if (exists) return;

    // اقرأ من assets
    final data = await rootBundle.load('assets/$_dbName');
    final bytes = data.buffer.asUint8List();

    // انسخ للجهاز
    await File(path).writeAsBytes(bytes, flush: true);
  }

  static Future<String> getDbPath() async {
    await copyDbFromAssetsIfNeeded();
    return _getDbPath();
  }
}
