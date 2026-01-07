import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final String TABLE_NAME = 'cart';
  static final String COLUMN_ID = 'id';
  static final String COLUMN_PRODUCT_NAME = 'product_name';
  static final String COLUMN_PRODUCT_ID = 'product_id';
  static final String COLUMN_PRICE = 'price';
  static final String COLUMN_IMAGE = 'image';
  static final String COLUMN_DESCRIPTION = 'description';
  static final String COLUMN_QUANTITY = 'quantity';

  DBHelper._();
  static final DBHelper getInstance = DBHelper._();

  Database? _database;

  Future<Database> init() async {
    if (_database != null) {
      return _database!;
    } else {
      _database = await openDB();
      return _database!;
    }
  }

  Future<Database> openDB() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path,'$TABLE_NAME.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $TABLE_NAME(
        $COLUMN_ID INTEGER PRIMARY KEY AUTOINCREMENT,
        $COLUMN_PRODUCT_ID INTEGER,
        $COLUMN_PRODUCT_NAME TEXT,
        $COLUMN_DESCRIPTION TEXT,
        $COLUMN_IMAGE TEXT,
        $COLUMN_PRICE INTEGER,
        $COLUMN_QUANTITY INTEGER
      )
    ''');
  }

  Future<bool> addProduct({
    required int productID,
    required String productName,
    required String productdesc,
    required String productImage,
    required int productprice,
    required int productquantity,
  }) async {
    var db = await init();

    int roweffected = await db.insert(TABLE_NAME, {
      COLUMN_PRODUCT_ID: productID,
      COLUMN_PRODUCT_NAME: productName,
      COLUMN_DESCRIPTION: productdesc,
      COLUMN_IMAGE: productImage,
      COLUMN_PRICE: productprice,
      COLUMN_QUANTITY: productquantity
    });
    return roweffected > 0;
  }

  Future<List<Map<String, dynamic>>> fetchProduct() async {
    var db = await init();
    List<Map<String, dynamic>> data = await db.query(TABLE_NAME);
    return data;
  }

  Future<bool> updateProduct({
    required int id,
    required int productquantity,
  }) async {
    var db = await init();
    int rowseffected = await db.update(
      TABLE_NAME,
      {
       COLUMN_QUANTITY: productquantity
      },
      where: '$COLUMN_ID = ?',
      whereArgs: [id],
    );
    return rowseffected > 0;
  }

  Future<bool> deleteProduct({required int id}) async {
    var db = await init();
    int roweffected = await db.delete(
      TABLE_NAME,
      where: '$COLUMN_ID = ?',
      whereArgs: [id],
    );
    return roweffected > 0;
  }
}
