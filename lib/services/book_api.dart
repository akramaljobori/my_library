import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

/// Talks to the Open Library search API.
class BookApi {
  Future<List<Book>> search(String query) async {
    final uri = Uri.https('openlibrary.org', '/search.json', {
      'q': query,
      'limit': '20',
      'fields': 'key,title,author_name,first_publish_year,cover_i',
    });
    final response = await http.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    final data =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    return (data['docs'] as List<dynamic>)
        .map((e) => Book.fromApi(e as Map<String, dynamic>))
        .toList();
  }
}
