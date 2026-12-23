import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/book.dart';

/// Hides all SQLite details from the UI (encapsulation).
class BookDatabase {
  BookDatabase._();
  static final BookDatabase instance = BookDatabase._();

  Future<Database>? _db;

  Future<Database> get _database => _db ??= _open();

  Future<Database> _open() async {
    return openDatabase(
      join(await getDatabasesPath(), 'library.db'),
      version: 1,
      onCreate: (db, version) => db.execute(
        'CREATE TABLE books(id TEXT PRIMARY KEY, title TEXT NOT NULL, '
        'author TEXT NOT NULL, year INTEGER, cover_id INTEGER, '
        'is_read INTEGER NOT NULL DEFAULT 0)',
      ),
    );
  }

  Future<List<SavedBook>> getAll() async {
    final rows = await (await _database).query('books', orderBy: 'title');
    return rows.map(SavedBook.fromMap).toList();
  }

  /// Returns false if the book is already saved.
  Future<bool> add(SavedBook book) async {
    final rowId = await (await _database).insert('books', book.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore);
    return rowId != 0;
  }

  Future<void> setRead(String id, bool isRead) async {
    await (await _database).update('books', {'is_read': isRead ? 1 : 0},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> delete(String id) async {
    await (await _database)
        .delete('books', where: 'id = ?', whereArgs: [id]);
  }
}
