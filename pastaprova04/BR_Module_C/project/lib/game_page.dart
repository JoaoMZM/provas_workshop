import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project/AppTexts.dart';
import 'package:project/services.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  List perguntas = [];
  List selecteds = [];
  List alternativas = [];
  int score = 0;
  Map pergunta = {};
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/data/riddle.json');
    List data = await jsonDecode(response);
    selecteds = await Services.loadBooks();
    setState(() {
      perguntas = data;
      perguntas = perguntas
          .where((p) => selecteds.contains(p["book"]))
          .toList();
    });
    perguntas.shuffle();
    pergunta = perguntas.first;
    alternativas = [pergunta["answer"], ...pergunta["wrong"]];
    print(alternativas);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leadingWidth: 200,
        leading: FilledButton(
          onPressed: () {},
          child: Text(
            'End Game',
            style: AppTexts.regularTexts.copyWith(color: Colors.white),
          ),
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
          ),
        ),
        actions: [
          Text(
            'Score $score',
            style: AppTexts.regularTexts.copyWith(color: Colors.white),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Opacity(
              opacity: 0.3,
              child: Container(
                height: double.maxFinite,
                width: double.maxFinite,
                child: Image.asset(
                  'assets/images/hogwarts.png',
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  pergunta["question"],
                  style: AppTexts.titles.copyWith(color: Colors.white),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton.filled(
                      onPressed: () {},
                      icon: ImageIcon(
                        AssetImage('assets/icons/question.png'),
                        color: Colors.black,
                        size: 96,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                      ),
                    ),
                    IconButton.filled(
                      onPressed: () {},
                      icon: ImageIcon(
                        AssetImage('assets/icons/book.png'),
                        color: Colors.black,
                        size: 96,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: GridView.builder(
                    itemCount: alternativas.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        width: 200,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          alternativas[index],
                          style: AppTexts.subtitles.copyWith(color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
