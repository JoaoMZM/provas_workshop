import 'dart:convert';

import 'package:edu_jp2026_mb_pm/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ScholarScreen extends StatefulWidget {
  final String id;
  ScholarScreen({super.key, required this.id});

  @override
  State<ScholarScreen> createState() => _ScholarScreenState();
}

class _ScholarScreenState extends State<ScholarScreen> {
  List scholars = [];
  List connected = [];
  List saved = [];
  bool favorito = false;
  Map scholar = {};
  bool isConnected = false;
  List opcoes = [
    'Competititon Preparation',
    'Peer Learning',
    'Project Collaboration',
    'Mock Interview',
  ];
  String opcaoSelecionada = 'Competititon Preparation';
  TextEditingController message = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/scholars.json');
    List data = jsonDecode(response);
    connected = await Services.loadConnection();
    saved = await Services.loadSaved();

    setState(() {
      scholars = data;
      scholar = scholars.firstWhere((s) => s["id"] == widget.id);
      isConnected = connected.any((c) => c["toScholarId"] == scholar["id"]);
      favorito = saved.any((s) => s["scholarId"] == scholar["id"]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: 280),
                    IconButton(
                      onPressed: () async {
                        if (favorito) {
                          saved.removeWhere(
                            (s) => s["scholarId"] == scholar["id"],
                          );
                          await Services.saveSaved(saved);
                          saved = await Services.loadSaved();
                          setState(() {
                            favorito = saved.any(
                              (s) => s["scholarId"] == scholar["id"],
                            );
                          });
                        } else {
                          saved.add({
                            "userId": "USR001",
                            "scholarId": scholar["id"],
                          });
                          await Services.saveSaved(saved);
                          saved = await Services.loadSaved();
                          setState(() {
                            favorito = saved.any(
                              (s) => s["scholarId"] == scholar["id"],
                            );
                          });
                        }
                      },
                      icon: Icon(
                        favorito ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.share)),
                  ],
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(
                      'assets/INC.png',
                      width: double.maxFinite,
                      fit: BoxFit.fitWidth,
                      height: 200,
                    ),

                    Positioned(
                      top: 150,
                      right: 250,
                      child: CircleAvatar(
                        radius: 50,
                        foregroundImage: AssetImage('assets/1.png'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 60),
                Row(children: [Text(scholar["name"]), Icon(Icons.verified)]),
                Text(scholar["field"]),
                Row(
                  children: [Icon(Icons.school), Text(scholar["university"])],
                ),
                Row(children: [Icon(Icons.place), Text(scholar["location"])]),
                FilledButton(
                  onPressed: () async {
                    await showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Container(
                          padding: EdgeInsets.all(16),
                          color: Colors.white,
                          width: double.maxFinite,
                          child: Column(
                            children: [
                              Text('Connect with Scholar'),
                              ...List.generate(4, (index) {
                                return ListTile(
                                  leading: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: opcaoSelecionada == opcoes[index]
                                          ? Colors.blue
                                          : Colors.white,
                                      border: Border.all(),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  title: Text(opcoes[index]),
                                  onTap: () {
                                    setState(() {
                                      opcaoSelecionada = opcoes[index];
                                    });
                                  },
                                );
                              }),
                              SizedBox(
                                width: double.maxFinite,
                                child: TextField(
                                  controller: message,
                                  decoration: InputDecoration(
                                    hint: Text('Message (optional)'),
                                    border: OutlineInputBorder(),
                                  ),
                                  maxLength: 100,
                                ),
                              ),
                              FilledButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () async {
                                  Map connection = {
                                    "id": "REQ00${connected.length + 1}",
                                    "toScholarId": scholar["id"],
                                    "status": "Pending",
                                    "purpose": opcaoSelecionada,
                                    "message": message.text,
                                  };
                                  connected.add(connection);
                                  await Services.saveConnection(connected);
                                  connected = await Services.loadConnection();
                                  setState(() {});
                                  Navigator.pop(context);
                                },
                                child: Text('Send request'),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: Text(isConnected ? 'Connect Request' : 'Pending'),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Skill Match'),
                      Text('${scholar["skillMatch"]}%'),
                      TextButton(onPressed: () {}, child: Text('Compare')),
                    ],
                  ),
                ),
                Row(
                  children: List.generate(scholar["badges"].length, (index) {
                    return Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Text(scholar["badges"][index]),
                    );
                  }),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [Text('Skill Match'), Text(scholar["bio"])],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Learning goals'),
                      ...List.generate(scholar["learningGoals"].length, (
                        index,
                      ) {
                        return Text(scholar["learningGoals"][index]);
                      }),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Technical Skills'),
                      ...List.generate(scholar["technicalSkills"].length, (
                        index,
                      ) {
                        return Text(scholar["technicalSkills"][index]);
                      }),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Competition Participation'),
                      ...List.generate(scholar["competitionHistory"].length, (
                        index,
                      ) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(scholar["competitionHistory"][index]["title"]),
                            Text(
                              scholar["competitionHistory"][index]["detail"],
                            ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
