import 'package:flutter/material.dart';
import '../models/book.dart';

class BookTile extends StatelessWidget {
  final Book book;
  final Widget trailing;

  const BookTile({super.key, required this.book, required this.trailing});

  @override
  Widget build(BuildContext context) {
    const placeholder = Icon(Icons.menu_book, size: 40);
    return ListTile(
      leading: SizedBox(
        width: 44,
        child: book.coverUrl == null
            ? placeholder
            : Image.network(book.coverUrl!,
                errorBuilder: (_, __, ___) => placeholder),
      ),
      title: Text(book.title),
      subtitle: Text(book.subtitle),
      trailing: trailing,
    );
  }
}
