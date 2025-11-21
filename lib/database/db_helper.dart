import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/booking.dart';

class DBHelper {
  DBHelper._init();
  static final DBHelper instance = DBHelper._init();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('booking.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        namaKendaraan TEXT NOT NULL,
        noPlat TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertBooking(Booking booking) async {
    final db = await instance.database;
    // toMap / toJson sesuai model kamu
    final id = await db.insert('bookings', booking.toMap());
    return id;
  }

  Future<List<Booking>> getBookings() async {
    final db = await instance.database;
    final result = await db.query('bookings', orderBy: 'id DESC');
    return result.map((e) => Booking.fromMap(e)).toList();
  }

  Future<int> deleteBooking(int id) async {
    final db = await instance.database;
    return await db.delete('bookings', where: 'id = ?', whereArgs: [id]);
  }
}
