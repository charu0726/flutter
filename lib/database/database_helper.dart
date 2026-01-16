import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/usage_model.dart';


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() {
    return instance;
  }

  // ---------------- DATABASE GETTER ----------------
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // ---------------- INIT DATABASE ----------------
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'vision_guard.db');

    return await openDatabase(
      path,
      version: 2, // 🔴 IMPORTANT: VERSION BUMP
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // ---------------- CREATE TABLES (FIRST INSTALL) ----------------
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        user_id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE usage_tracking (
        log_id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        log_type TEXT,
        value INTEGER,
        timestamp TEXT
      )
    ''');
  }

  // ---------------- DATABASE UPGRADE ----------------
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS usage_tracking (
          log_id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id INTEGER,
          log_type TEXT,
          value INTEGER,
          timestamp TEXT
        )
      ''');
    }
  }

  // ---------------- USER REGISTER ----------------
  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert('users', user,
        conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  // ---------------- USER LOGIN ----------------
Future<UserModel?> loginUser(String email, String password) async {
  final db = await database;

  final result = await db.query(
    'users',
    where: 'email = ? AND password = ?',
    whereArgs: [email, password],
  );

  if (result.isNotEmpty) {
    return UserModel.fromMap(result.first);
  }
  return null;
}


  // ---------------- INSERT USAGE ----------------
  Future<void> insertUsage({
    required int userId,
    required String logType,
    required int value,
  }) async {
    final db = await database;

    await db.insert('usage_tracking', {
      'user_id': userId,
      'log_type': logType,
      'value': value,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  // ---------------- MONTHLY REPORT ----------------
Future<List<UsageModel>> getMonthlyReport(int userId) async {
  final db = await database;

  final result = await db.rawQuery('''
    SELECT 
      substr(timestamp, 1, 7) AS month,
      COUNT(*) AS total_events,
      SUM(value) AS total_value
    FROM usage_tracking
    WHERE user_id = ?
    GROUP BY month
    ORDER BY month DESC
  ''', [userId]);

  return result.map((e) => UsageModel.fromMap(e)).toList();
}
}