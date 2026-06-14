import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('library.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE majors (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT UNIQUE
    )
  ''');

    await db.execute('''
    CREATE TABLE years (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      major_id INTEGER,
      UNIQUE(name, major_id),
      FOREIGN KEY (major_id) REFERENCES majors(id) ON DELETE CASCADE
    )
  ''');
    await db.execute('''
  CREATE TABLE subjects (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    year_id INTEGER,
    semester TEXT,
    UNIQUE(name, year_id),
    FOREIGN KEY (year_id) REFERENCES years(id) ON DELETE CASCADE
  )
''');
    await db.execute('''
  CREATE TABLE IF NOT EXISTS lectures (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    subject_id INTEGER,
    title TEXT,
    type TEXT,
    semester TEXT,
    encrypted_path TEXT,
    created_at TEXT,
    FOREIGN KEY (subject_id) REFERENCES subjects(id)
  )
''');




  }

  Future<List<Map<String, dynamic>>> getLecturesBySubject(int subjectId) async {
    final db = await instance.database;
    return await db.query(
      'lectures',
      where: 'subject_id = ?',
      whereArgs: [subjectId],
      orderBy: 'created_at DESC',
    );
  }

  Future<void> insertLectureIfNotExists({
    required int subjectId,
    required String title,
    required String type,
    required String semester,
    required String encryptedPath,
  }) async {
    final db = await instance.database;

    // تحقق إذا كانت المحاضرة موجودة مسبقاً (مثلاً حسب العنوان والمادة)
    final existing = await db.query(
      'lectures',
      where: 'subject_id = ? AND title = ? AND type = ? AND semester = ?',
      whereArgs: [subjectId, title, type, semester],
    );

    if (existing.isEmpty) {
      await db.insert(
        'lectures',
        {
          'subject_id': subjectId,
          'title': title,
          'type': type,
          'semester': semester,
          'encrypted_path': encryptedPath,
          'created_at': DateTime.now().toIso8601String(),
        },
      );
    }
  }

  Future<void> insertMajorIfNotExists(String name) async {
    final db = await instance.database;

    final result = await db.query(
      'majors',
      where: 'name = ?',
      whereArgs: [name],
    );

    if (result.isEmpty) {
      await db.insert(
        'majors',
        {'name': name},
      );
    }
  }


  Future<List<Map<String, dynamic>>> getAllMajors() async {
    final db = await instance.database;
    return await db.query('majors');
  }
  Future<List<Map<String, dynamic>>> getYearsByMajor(int majorId) async {
    final db = await instance.database;
    return await db.query(
      'years',
      where: 'major_id = ?',
      whereArgs: [majorId],
    );
  }
  Future<List<Map<String, dynamic>>> getSubjectsByYear(int yearId,String semester) async {
    final db = await instance.database;
    return await db.query(
      'subjects',
      where: 'year_id = ? AND semester = ?',
      whereArgs: [yearId, semester],
    );
  }

  Future<void> insertYearIfNotExists(String yearName, int majorId) async {
    final db = await instance.database;

    final result = await db.query(
      'years',
      where: 'name = ? AND major_id = ?',
      whereArgs: [yearName, majorId],
    );

    if (result.isEmpty) {
      await db.insert(
        'years',
        {
          'name': yearName,
          'major_id': majorId,
        },
      );
    }
  }

  Future<void> insertSubjectIfNotExists(String subjectName, int yearId,String semester) async {
    final db = await instance.database;

    final result = await db.query(
      'subjects',
      where: 'name = ? AND year_id = ?',
      whereArgs: [subjectName, yearId],
    );

    if (result.isEmpty) {
      await db.insert(
        'subjects',
        {
          'name': subjectName,
          'year_id': yearId,
          'semester':semester
        },
      );
    }
  }



}
