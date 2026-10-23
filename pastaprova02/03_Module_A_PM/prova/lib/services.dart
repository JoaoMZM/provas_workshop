import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract class Services {
  static Future<List> loadTps() async {
    final prefs = await SharedPreferences.getInstance();

    String tps = prefs.getString('tps') ?? '';

    if (tps.isEmpty || tps == '[]') {
      saveTps([]);
      return [];
    }
    List tpsList = await jsonDecode(tps);

    return tpsList;
  }

  static Future<void> saveTps(List tps) async {
    final prefs = await SharedPreferences.getInstance();

    String tpsString = jsonEncode(tps);

    await prefs.setString('tps', tpsString);
  }

  static Future<List> loadResults() async {
    final prefs = await SharedPreferences.getInstance();

    String tps = prefs.getString('results') ?? '';

    if (tps.isEmpty || tps == '[]') {
      saveTps([]);
      return [];
    }
    List tpsList = await jsonDecode(tps);

    return tpsList;
  }

  static Future<void> saveResults(List tps) async {
    final prefs = await SharedPreferences.getInstance();

    String tpsString = jsonEncode(tps);

    await prefs.setString('results', tpsString);
  }
}
