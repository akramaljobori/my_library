import 'package:flutter/material.dart';
import '../data/book_database.dart';
import '../models/book.dart';
import '../services/book_api.dart';
import 'book_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _api = BookApi();
  final _controller = TextEditingController();
  List<Book> _books = [];
  bool _loading = false;
  String _message = 'ابحث عن كتاب بالعنوان أو المؤلف';

  Future<void> _search() async {
    final query = _controller.text.trim();
    if (query.isEmpty || _loading) return;
    setState(() => _loading = true);
    try {
      final books = await _api.search(query);
      if (!mounted) return;
      setState(() {
        _books = books;
        _message = 'لا توجد نتائج';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _books = [];
        _message = 'تعذر البحث. تحقق من الإنترنت وحاول مجدداً';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save(Book book) async {
    final added = await BookDatabase.instance.add(SavedBook.fromBook(book));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(added ? 'تم حفظ الكتاب' : 'الكتاب محفوظ مسبقاً')));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _search(),
          decoration: InputDecoration(
            labelText: 'اسم الكتاب أو المؤلف',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
                icon: const Icon(Icons.search), onPressed: _search),
          ),
        ),
      ),
      Expanded(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _books.isEmpty
                ? Center(child: Text(_message))
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (_, i) => BookTile(
                      book: _books[i],
                      trailing: IconButton(
                        icon: const Icon(Icons.bookmark_add),
                        tooltip: 'حفظ',
                        onPressed: () => _save(_books[i]),
                      ),
                    ),
                  ),
      ),
    ]);
  }
}
