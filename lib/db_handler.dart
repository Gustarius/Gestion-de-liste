import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import "dart:io" as io;
import 'package:path/path.dart';

import 'modele.dart';

class DBHelper {
  static Database? _db;

  Future<Database?> get db async {
    if (_db != null) return _db;
    _db = await _initDB('redacteurs.db');
    return null;
  }

  initDatabase() async {
    io.Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'redacteurs.db');
    var db = await openDatabase(path, version: 1, onCreate: _createDB);
    return db;
  }

  _createDB(Database db, int version) async {
    // Create the "redacteurs" table
    await db.execute(
      'CREATE TABLE redacteurs(id INTEGER PRIMARY KEY AUTOINCREMENT, nom TEXT NOT NULL, email TEXT NOT NULL)',
    );
  }

  //Insert a new Redacteur into the database
  Future<Redacteur> insert(Redacteur redacteur) async {
    var dbClient = await db;
    await dbClient?.insert('redacteurs', redacteur.toMap());
    return redacteur;
  }

  Future<List<Redacteur>> getRedacteurs() async {
    var dbClient = await db;
    final List<Map<String, Object?>> QueryResult = await dbClient!.rawQuery(
      'SELECT * FROM redacteurs',
    );
    return QueryResult.map((e) => Redacteur.fromMap(e)).toList();
  }

  Future<int> delete(int id) async {
    var dbClient = await db;
    return await dbClient!.delete(
      'redacteurs',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> update(Redacteur redacteur) async {
    var dbClient = await db;
    return await dbClient!.update(
      'redacteurs',
      redacteur.toMap(),
      where: 'id = ?',
      whereArgs: [redacteur.id],
    );
  }

  // ignore: body_might_complete_normally_nullable
  Future<Database?> _initDB(String s) async {}
}
