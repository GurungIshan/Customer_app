// import 'package:sqflite/sqflite.dart';
// // ignore: depend_on_referenced_packages
// import 'package:path/path.dart';

// class AppDatabase {
//   static Database? _database;
//   static const _dbName = 'mero_din.db';
//   static const _dbVersion = 1;

//   static Future<Database> get instance async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }

//   // static Future<Database> _initDatabase() async {
//   //   final dbPath = await getDatabasesPath();
//   //   final path = join(dbPath, _dbName);
//   //   return await openDatabase(path, version: _dbVersion, onCreate: _onCreate);
//   // }

//   // static Future<void> _onCreate(Database db, int version) async {
//   //   await db.execute(StandardDateModel.createTableQuery);
//   // }

//   static Future<void> clearTable(String tableName) async {
//     final db = await instance;
//     await db.delete(tableName);
//   }

//   static Future<void> clearAll() async {
//     final db = await instance;
//     // final tables = [StandardDateModel.tableName];
//     for (final t in tables) {
//       await db.delete(t);
//     }
//   }
// }
