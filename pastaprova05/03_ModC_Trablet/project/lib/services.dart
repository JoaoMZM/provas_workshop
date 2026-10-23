import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class Services {
  static Future<List> loadPresets() async {
    final prefs = await SharedPreferences.getInstance();

    String presetsString = prefs.getString('presets') ?? '';

    if (presetsString.isEmpty) {
      final response = await rootBundle.loadString('assets/preset-timers.json');
      List data = await jsonDecode(response);

      savePresets(data);
      return data;
    }

    List presets = await jsonDecode(presetsString);
    return presets;
  }

  static Future<void> savePresets(List presets) async {
    final prefs = await SharedPreferences.getInstance();
    String presetsString = jsonEncode(presets);

    await prefs.setString('presets', presetsString);
    return;
  }
}
