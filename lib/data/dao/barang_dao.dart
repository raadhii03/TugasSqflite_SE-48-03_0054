import 'package:sqflite/sqflite.dart';
import '../../model/Barang.dart';
import '../db/db_helper.dart';

class BarangDao {
  final DbHelper dbHelper;

  BarangDao(this.dbHelper);

  Future<List<Barang>> getAllBarang() async {
    final Database db = await dbHelper.database;
    final maps = await db.query(
      'barang',
      orderBy: 'id DESC',
    );
    return maps.map((map) => Barang.fromMap(map)).toList();
  }

  Future<int> insertBarang(Barang barang) async {
    final Database db = await dbHelper.database;
    return await db.insert(
      'barang',
      barang.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updateBarang(Barang barang) async {
    if (barang.id == null) return 0;
    final Database db = await dbHelper.database;
    return await db.update(
      'barang',
      barang.toMap(),
      where: 'id = ?',
      whereArgs: [barang.id],
    );
  }

  Future<int> deleteBarang(int id) async {
    final Database db = await dbHelper.database;
    return await db.delete(
      'barang',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
