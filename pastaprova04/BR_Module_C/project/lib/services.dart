import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract class Services {
  static Future<List> loadBooks() async {
    final prefs = await SharedPreferences.getInstance();
    String booksString = prefs.getString('books') ?? '';

    if (booksString.isEmpty) {
      saveBooks([1, 2]);
      return [];
    }

    List books = await jsonDecode(booksString);
    return books;
  }

  static Future<void> saveBooks(List books) async {
    final prefs = await SharedPreferences.getInstance();
    String booksString = jsonEncode(books);
    await prefs.setString('books', booksString);
  }
}
