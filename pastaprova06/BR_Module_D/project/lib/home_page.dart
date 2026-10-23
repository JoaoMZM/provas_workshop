import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List matches = [];
  List matchesFiltradas = [];
  Map summary = {};
  @override
  void initState() {
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/goalpass.json');
    final response2 = await rootBundle.loadString('assets/goalpass.json');
    List data = await jsonDecode(response)["matches"];
    Map data2 = await jsonDecode(response2)["summary"];
    setState(() {
      matches = data;
      summary = data2;
      matchesFiltradas = matches;
    });
  }

  void filtrar(String value) async {
    matchesFiltradas = matches
        .where(
          (m) =>
              m["homeTeam"].toLowerCase().contains(value.toLowerCase()) ||
              m["awayTeam"].toLowerCase().contains(value.toLowerCase()) ||
              m["stadium"].toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GoalPass'), actions: [Icon(Icons.person)]),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hint: Text('Search a team or stadium'),
                ),
                onChanged: (value) {
                  filtrar(value);
                },
              ),
              Row(
                spacing: 8,
                children: [
                  Container(
                    width: 99,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        Text(
                          'Open Matches',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                        Text(
                          summary["openMatches"].toString(),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        Text(
                          'Sould Out',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                        Text(
                          summary["soldOutMatches"].toString(),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        Text(
                          'Vip Seats Remaining',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                        Text(
                          summary["vipSeatsRemaining"].toString(),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.clip,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Text('Partidas Futuras'),
              Expanded(
                child: ListView.builder(
                  itemCount: matchesFiltradas.length,
                  itemBuilder: (context, index) {
                    Map match = matchesFiltradas[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(id: match["id"]),
                          ),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 16),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              'Match name: ${match["overview"]["description"]}',
                            ),
                            Text('Stadium name: ${match["stadium"]}'),
                            Text('Distance: ${match["distance"]}'),
                            Text(
                              'Price from ${match["overview"]["categories"][1]["price"]}.00',
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
