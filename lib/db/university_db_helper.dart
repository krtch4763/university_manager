import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/university.dart';

class UniversityDBHelper {
  static final UniversityDBHelper _instance = UniversityDBHelper._internal();
  factory UniversityDBHelper() => _instance;
  UniversityDBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'universities.db');

    return await openDatabase(
      path,
      version: 2, // ✅ เพิ่ม version ใหม่
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE universities (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            city TEXT,
            type TEXT,
            website TEXT,
            logoUrl TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE universities ADD COLUMN logoUrl TEXT');
        }
      },
    );
  }

  Future<List<University>> getUniversities() async {
    final db = await database;
    final result = await db.query('universities', orderBy: 'id ASC'); // ✅ เรียงตาม id (เพิ่มใหม่อยู่ล่างสุด)
    return result.map((json) => University.fromMap(json)).toList();
  }

  Future<int> insertUniversity(University university) async {
    final db = await database;
    return await db.insert('universities', university.toMap());
  }

  Future<int> updateUniversity(University university) async {
    final db = await database;
    return await db.update(
      'universities',
      university.toMap(),
      where: 'id = ?',
      whereArgs: [university.id],
    );
  }

  Future<int> deleteUniversity(int id) async {
    final db = await database;
    return await db.delete('universities', where: 'id = ?', whereArgs: [id]);
  }
}
