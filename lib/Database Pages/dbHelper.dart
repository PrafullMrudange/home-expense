
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../Models/model.dart';

class DBHelper {

  DBHelper._();

  static final DBHelper _instance = DBHelper._();

  static DBHelper getInstance() => _instance;

  Database? mDb;

  static const String DB_NAME = "expense.db";
  static const String TABLE_NAME = "expense";

  static const String COLUMN_EXPENSE_ID = "id";
  static const String COLUMN_EXPENSE_TITLE = "title";
  static const String COLUMN_EXPENSE_DESC = "desc";
  static const String COLUMN_EXPENSE_AMOUNT = "amount";
  static const String COLUMN_EXPENSE_TYPE = "type";
  static const String COLUMN_EXPENSE_CATEGORY = "category";
  static const String COLUMN_EXPENSE_CREATED_AT = "created_at";

  Future<Database> initDB() async {

    mDb ??= await openDB();

    return mDb!;
  }

  Future<Database> openDB() async {

    Directory appDir = await getApplicationDocumentsDirectory();

    String dbPath = join(appDir.path, DB_NAME);

    return await openDatabase(
      dbPath,
      version: 2,

      onCreate: (db, version) async {

        await db.execute("""
          CREATE TABLE $TABLE_NAME (
            $COLUMN_EXPENSE_ID INTEGER PRIMARY KEY AUTOINCREMENT,
            $COLUMN_EXPENSE_TITLE TEXT,
            $COLUMN_EXPENSE_DESC TEXT,
            $COLUMN_EXPENSE_AMOUNT INTEGER,
            $COLUMN_EXPENSE_TYPE INTEGER,
            $COLUMN_EXPENSE_CATEGORY TEXT DEFAULT 'Other',
            $COLUMN_EXPENSE_CREATED_AT TEXT
          )
        """);

      },

      onUpgrade: (db, oldVersion, newVersion) async {

        if (oldVersion < 2) {

          await db.execute("""
            ALTER TABLE $TABLE_NAME
            ADD COLUMN $COLUMN_EXPENSE_CATEGORY TEXT DEFAULT 'Other'
          """);

        }

      },
    );
  }

  Future<bool> insertExpense(ExpenseModel expense) async {

    Database db = await initDB();

    int rowsEffected = await db.insert(
      TABLE_NAME,
      expense.toMap(),
    );

    return rowsEffected > 0;
  }

  Future<List<Map<String, dynamic>>> fetchAllExpenses() async {

    Database db = await initDB();

    List<Map<String, dynamic>> expenses =
    await db.query(TABLE_NAME);

    return expenses;
  }

  Future<int> updateExpense(ExpenseModel expense) async {

    Database db = await initDB();

    int rowsEffected = await db.update(
      TABLE_NAME,
      expense.toMap(),
      where: "id = ?",
      whereArgs: [expense.id],
    );

    return rowsEffected;
  }

  Future<int> deleteExpense(int id) async {

    Database db = await initDB();

    int rowsEffected = await db.delete(
      TABLE_NAME,
      where: "id = ?",
      whereArgs: [id],
    );

    return rowsEffected;
  }
}
