import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project/AppTexts.dart';
import 'package:project/books_page.dart';
import 'package:project/game_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  List textosPagina = [];
  AudioPlayer player = AudioPlayer();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    player.setReleaseMode(ReleaseMode.loop);
    player.play(AssetSource('assets/audios/magic-in-the-air.mp3'));
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString(
      'assets/data/how-to-play.json',
    );
    List data = jsonDecode(response);
    setState(() {
      textosPagina = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: double.maxFinite,
              width: double.maxFinite,
              child: Image.asset(
                'assets/images/hogwarts.png',
                fit: BoxFit.fitHeight,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'HP \n Riddle',
                  style: AppTexts.titles,
                  textAlign: TextAlign.center,
                ),

                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 36, 36, 36),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 8,
                    children: [
                      Text(
                        'Recent Score',
                        style: AppTexts.regularTexts.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '1',
                        style: AppTexts.regularTexts.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '2',
                        style: AppTexts.regularTexts.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '0',
                        style: AppTexts.regularTexts.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              height: double.maxFinite,
                              color: Colors.brown,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/parchment.png',
                                    width: double.maxFinite,
                                    height: double.maxFinite,
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(16),
                                    child: Column(
                                      spacing: 8,
                                      children: [
                                        Image.asset(
                                          'assets/images/appiconwithradius.png',
                                          width: 50,
                                          height: 50,
                                        ),
                                        Text(
                                          'How to play',
                                          style: AppTexts.subtitles,
                                        ),
                                        ...List.generate(textosPagina.length, (
                                          index,
                                        ) {
                                          String texto = textosPagina[index];
                                          return Text(
                                            texto,
                                            style: AppTexts.regularTexts
                                                .copyWith(fontSize: 18),
                                          );
                                        }),
                                        FilledButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text('Done'),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      icon: Icon(Icons.info, color: Colors.white),
                    ),
                    FilledButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => GamePage()),
                        );
                      },
                      child: Text(
                        'Play',
                        style: AppTexts.regularTexts.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(4),
                        ),
                        backgroundColor: Colors.orangeAccent,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => BooksPage()),
                        );
                      },
                      icon: Icon(Icons.settings, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
