import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/product.dart';

class LocalProductService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'luxestep_admin.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id TEXT PRIMARY KEY,
            data TEXT NOT NULL,
            synced INTEGER NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  static Future<void> saveProduct(Product product, {bool synced = false}) async {
    final db = await database;

    await db.insert(
      'products',
      {
        'id': product.id,
        'data': jsonEncode(product.toLocalJson()),
        'synced': synced ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<Product>> getProducts() async {
    final db = await database;
    final rows = await db.query('products');

    return rows.map((row) {
      final id = row['id'].toString();
      final data = jsonDecode(row['data'].toString()) as Map<String, dynamic>;
      return Product.fromJson(id, data);
    }).toList();
  }

  static Future<List<Product>> getUnsyncedProducts() async {
    final db = await database;

    final rows = await db.query(
      'products',
      where: 'synced = ?',
      whereArgs: [0],
    );

    return rows.map((row) {
      final id = row['id'].toString();
      final data = jsonDecode(row['data'].toString()) as Map<String, dynamic>;
      return Product.fromJson(id, data);
    }).toList();
  }

  static Future<void> markAsSynced(String id) async {
    final db = await database;

    await db.update(
      'products',
      {'synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<void> deleteProduct(String id) async {
    final db = await database;

    await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}