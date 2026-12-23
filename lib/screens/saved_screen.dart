import 'package:flutter/material.dart';
import '../data/book_database.dart';
import '../models/book.dart';
import 'book_tile.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  final _db = BookDatabase.instance;
  late Future<List<SavedBook>> _books = _db.getAll();

  Future<void> _change(Future<void> action) async {
    await action;
    if (!mounted) return;
    setState(() {
      _books = _db.getAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SavedBook>>(
      future: _books,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('تعذر قراءة قاعدة البيانات'));
        }
        final books = snapshot.data;
        if (books == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (books.isEmpty) {
          return const Center(child: Text('احفظ كتاباً من صفحة البحث'));
        }
        return ListView.builder(
          itemCount: books.length,
          itemBuilder: (_, i) {
            final book = books[i];
            return BookTile(
              book: book,
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                Checkbox(
                  value: book.isRead,
                  onChanged: (v) => _change(_db.setRead(book.id, v ?? false)),
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  tooltip: 'حذف',
                  onPressed: () => _change(_db.delete(book.id)),
                ),
              ]),
            );
          },
        );
      },
    );
  }
}
