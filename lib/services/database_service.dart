import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/word.dart';
import '../data/initial_words.dart';

class DatabaseService {
  static Database? _database;
  static const String _databaseName = 'word_study.db';
  static const int _databaseVersion = 1;
  static const String _tableName = 'words';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        english TEXT NOT NULL,
        korean TEXT NOT NULL,
        pronunciation TEXT,
        examples TEXT NOT NULL,
        exampleTranslations TEXT NOT NULL,
        category TEXT NOT NULL,
        isMemorized INTEGER DEFAULT 0,
        reviewCount INTEGER DEFAULT 0,
        lastReviewDate TEXT,
        difficulty INTEGER DEFAULT 3
      )
    ''');

    // Insert initial words
    await _insertInitialWords(db);
  }

  Future<void> _insertInitialWords(Database db) async {
    final words = InitialWords.getAllWords();
    for (var word in words) {
      await db.insert(_tableName, word.toMap());
    }
  }

  // CRUD Operations
  Future<List<Word>> getAllWords() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(_tableName);
    return List.generate(maps.length, (i) => Word.fromMap(maps[i]));
  }

  Future<List<Word>> getWordsByCategory(String category) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'category = ?',
      whereArgs: [category],
    );
    return List.generate(maps.length, (i) => Word.fromMap(maps[i]));
  }

  Future<List<Word>> getUnmemorizedWords({String? category}) async {
    final db = await database;
    String? where;
    List<dynamic>? whereArgs;
    
    if (category != null) {
      where = 'isMemorized = ? AND category = ?';
      whereArgs = [0, category];
    } else {
      where = 'isMemorized = ?';
      whereArgs = [0];
    }
    
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: where,
      whereArgs: whereArgs,
    );
    return List.generate(maps.length, (i) => Word.fromMap(maps[i]));
  }

  Future<List<Word>> searchWords(String query) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      _tableName,
      where: 'english LIKE ? OR korean LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return List.generate(maps.length, (i) => Word.fromMap(maps[i]));
  }

  Future<int> updateWord(Word word) async {
    final db = await database;
    return await db.update(
      _tableName,
      word.toMap(),
      where: 'id = ?',
      whereArgs: [word.id],
    );
  }

  Future<int> insertWord(Word word) async {
    final db = await database;
    return await db.insert(_tableName, word.toMap());
  }

  Future<int> deleteWord(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, int>> getStatistics() async {
    final db = await database;
    
    final totalCount = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $_tableName')
    ) ?? 0;
    
    final memorizedCount = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $_tableName WHERE isMemorized = 1')
    ) ?? 0;
    
    final reviewedCount = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $_tableName WHERE reviewCount > 0')
    ) ?? 0;
    
    return {
      'total': totalCount,
      'memorized': memorizedCount,
      'reviewed': reviewedCount,
      'remaining': totalCount - memorizedCount,
    };
  }

  Future<List<Word>> getRandomWords(int count, {bool unmemorizedOnly = true}) async {
    final db = await database;
    String query = 'SELECT * FROM $_tableName';
    
    if (unmemorizedOnly) {
      query += ' WHERE isMemorized = 0';
    }
    
    query += ' ORDER BY RANDOM() LIMIT $count';
    
    final List<Map<String, dynamic>> maps = await db.rawQuery(query);
    return List.generate(maps.length, (i) => Word.fromMap(maps[i]));
  }
}