import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  static const _databaseName = "MyDatabase.db";
  // v2 adds photoPath column
  static const _databaseVersion = 2;

  static const table = 'my_table';

  static const columnId = '_id';
  static const columnName = 'name';
  static const columnAge = 'age';
  static const columnPhotoPath = 'photoPath';

  late Database _db;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, _databaseName);

    _db = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE $table (
            $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
            $columnName TEXT NOT NULL,
            $columnAge INTEGER NOT NULL,
            $columnPhotoPath TEXT
          )
        ''');
      },
      onUpgrade: (db, oldV, _) async {
        if (oldV < 2) {
          await db
              .execute('ALTER TABLE $table ADD COLUMN $columnPhotoPath TEXT;');
        }
      },
    );

    _initialized = true;
  }

  // ---- helpers ----
  Future<bool> exists(int id) async {
    final r = await _db.query(
      table,
      columns: [columnId],
      where: '$columnId = ?',
      whereArgs: [id],
      limit: 1,
    );
    return r.isNotEmpty;
  }

  // ---- CRUD ----
  Future<int> insert(Map<String, dynamic> row) async => _db.insert(table, row);

  Future<List<Map<String, dynamic>>> queryAllRows() async =>
      _db.query(table, orderBy: '$columnId ASC');

  Future<Map<String, dynamic>?> getById(int id) async {
    final r = await _db.query(
      table,
      where: '$columnId = ?',
      whereArgs: [id],
      limit: 1,
    );
    return r.isNotEmpty ? r.first : null;
  }

  Future<int> update(Map<String, dynamic> row) async {
    final id = row[columnId] as int;
    return _db.update(
      table,
      row,
      where: '$columnId = ?',
      whereArgs: [id],
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<int> delete(int id) async =>
      _db.delete(table, where: '$columnId = ?', whereArgs: [id]);

  Future<int> deleteAll() async => _db.delete(table);
}
