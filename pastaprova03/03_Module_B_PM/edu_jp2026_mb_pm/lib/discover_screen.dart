import 'dart:convert';
import 'dart:io';

import 'package:edu_jp2026_mb_pm/scholar_screen.dart';
import 'package:edu_jp2026_mb_pm/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  List scholars = [];
  List filtredScholars = [];
  List countries = [];
  List skills = [];
  List selectedCountries = [];
  List selectedSkills = [];
  List saved = [];
  List connections = [];
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/scholars.json');
    final response2 = await rootBundle.loadString('assets/countries.json');
    final response3 = await rootBundle.loadString('assets/skills.json');

    List data = jsonDecode(response);
    List data2 = jsonDecode(response2);
    List data3 = jsonDecode(response3);
    saved = await Services.loadSaved();
    connections = await Services.loadConnection();

    print(saved);
    print(connections);
    setState(() {
      scholars = data;
      countries = data2;
      skills = data3;
      filtredScholars = scholars;
    });
  }

  void search(String value) {
    print(value);
    filtredScholars = scholars
        .where(
          (s) =>
              s["name"].contains(value) ||
              s["country"].contains(value) ||
              s["university"].contains(value) ||
              s["field"].contains(value),
        )
        .toList();
    setState(() {});
  }

  void filterCountry() {
    if (selectedCountries.isNotEmpty) {
      filtredScholars = filtredScholars
          .where((s) => selectedCountries.contains(s["country"]))
          .toList();
    }
  }

  void filterSkill() {
    if (selectedSkills.isNotEmpty) {
      filtredScholars = filtredScholars
          .where((s) => selectedSkills.contains(s["primarySkillId"]))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            spacing: 16,
            children: [
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hint: Text('Search scholars'),
                ),
                onChanged: (value) {
                  search(value);
                },
              ),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    return FilledButton(
                      onPressed: () {},
                      child: Text(countries[index]["name"]),
                    );
                  },
                ),
              ),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: skills.length,
                  itemBuilder: (context, index) {
                    return FilledButton(
                      onPressed: () {},
                      child: Text(skills[index]["name"]),
                    );
                  },
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: filtredScholars.length,
                  itemBuilder: (context, index) {
                    Map scholar = filtredScholars[index];
                    bool favorito = saved.any(
                      (s) => s["scholarId"] == scholar["id"],
                    );
                    bool conectado = connections.any(
                      (c) => c["toScholarId"] == scholar["id"],
                    );
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ScholarScreen(id: scholar["id"]);
                            },
                          ),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 16),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(),
                        ),
                        child: Column(
                          spacing: 8,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 30,
                              foregroundImage: AssetImage('assets/$index.png'),
                            ),
                            Text(scholar["name"]),
                            Text(scholar["university"]),
                            Text(scholar["field"]),
                            Text(scholar["skillMatch"].toString()),
                            Text(scholar["onlineStatus"]),
                            IconButton(
                              onPressed: () async {
                                if (favorito) {
                                  saved.removeWhere(
                                    (s) => s["scholarId"] == scholar["id"],
                                  );
                                  await Services.saveSaved(saved);
                                  saved = await Services.loadSaved();
                                  setState(() {});
                                } else {
                                  saved.add({
                                    "userId": "USR001",
                                    "scholarId": scholar["id"],
                                  });
                                  await Services.saveSaved(saved);
                                  saved = await Services.loadSaved();
                                  setState(() {});
                                }
                              },
                              icon: Icon(
                                favorito
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                              ),
                            ),
                            FilledButton(
                              onPressed: () {},
                              child: Text(conectado ? 'Pending' : 'Connect'),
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
