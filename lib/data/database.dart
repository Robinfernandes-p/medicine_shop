// lib/services/database_helper.dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('profile.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE profile (
            id TEXT PRIMARY KEY,
            imagePath TEXT
          )
        ''');
      },
    );
  }

  Future<void> saveProfileImage(String userId, String? imagePath) async {
    final db = await database;
    await db.insert(
      'profile',
      {'id': userId, 'imagePath': imagePath},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getProfileImagePath(String userId) async {
    final db = await database;
    final result = await db.query(
      'profile',
      where: 'id = ?',
      whereArgs: [userId],
    );
    return result.isNotEmpty ? result.first['imagePath'] as String? : null;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}