import 'dart:convert';

import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class Services {
  static Future<List> loadTickets() async {
    final prefs = await SharedPreferences.getInstance();

    String ticketsString = prefs.getString('tickets') ?? '';

    if (ticketsString.isEmpty) {
      final response = await rootBundle.loadString('assets/goalpass.json');

      List data = await jsonDecode(response)["tickets"];

      await saveTickets(data);
      return data;
    }

    List tickets = await jsonDecode(ticketsString);

    return tickets;
  }

  static Future<void> saveTickets(List tickets) async {
    final prefs = await SharedPreferences.getInstance();
    String ticketsString = jsonEncode(tickets);
    await prefs.setString('tickets', ticketsString);
  }
}
