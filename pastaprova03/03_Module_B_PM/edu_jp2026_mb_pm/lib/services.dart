import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class Services {
  static Future<List> loadSaved() async {
    final prefs = await SharedPreferences.getInstance();

    String saved = prefs.getString('saved') ?? '';

    if (saved.isEmpty) {
      final response = await rootBundle.loadString(
        'assets/saved_scholars.json',
      );
      List data = jsonDecode(response);
      saveSaved(data);
      return data;
    }

    return jsonDecode(saved);
  }

  static Future<void> saveSaved(List saved) async {
    final prefs = await SharedPreferences.getInstance();
    String savedString = jsonEncode(saved);
    await prefs.setString('saved', savedString);
  }

  static Future<List> loadConnection() async {
    final prefs = await SharedPreferences.getInstance();

    String connection = prefs.getString('connection') ?? '';

    if (connection.isEmpty) {
      final response = await rootBundle.loadString(
        'assets/connection_requests.json',
      );
      List data = jsonDecode(response);
      saveConnection(data);
      return data;
    }

    return jsonDecode(connection);
  }

  static Future<void> saveConnection(List connection) async {
    final prefs = await SharedPreferences.getInstance();
    String connectionString = jsonEncode(connection);
    await prefs.setString('connection', connectionString);
  }
}
