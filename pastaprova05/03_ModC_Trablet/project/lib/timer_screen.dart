import 'dart:async';

import 'package:flutter/material.dart';
import 'package:project/notifiers.dart';
import 'package:project/services.dart';
import 'package:project/styles.dart';

class TimerScreen extends StatefulWidget {
  final int selected;
  const TimerScreen({super.key, required this.selected});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  List presets = [];
  Map preset = {};
  int segundos = 0;
  int segundosTotais = 0;
  int milisegundos = 0;
  int milisegundosTotais = 0;
  Timer? timer;
  Timer? timerMilisegundos;
  Color color = Colors.blue;
  bool primeiraVez = true;
  bool timerRodando = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregar();
  }

  void carregar() async {
    presets = await Services.loadPresets();
    preset = presets[widget.selected];
    segundosTotais = preset["durationMinutes"] * 60;

    milisegundosTotais = preset["durationMinutes"] * 60 * 1000;

    String cat = preset["category"];
    color = cat == "reading"
        ? Colors.cyan.withAlpha(50)
        : cat == "communication"
        ? Colors.orange.withAlpha(50)
        : cat == "module"
        ? Colors.green.withAlpha(50)
        : Colors.pink.withAlpha(50);
    IconData icon = cat == "reading"
        ? Icons.document_scanner
        : cat == "communication"
        ? Icons.announcement
        : cat == "module"
        ? Icons.flag
        : Icons.auto_awesome_mosaic;
    if (primeiraVez) {
      segundos = segundosTotais;
      milisegundos = milisegundosTotais;
      primeiraVez = false;
    }
    setState(() {});
  }

  void comecarTimer() async {
    timerRodando = true;
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        segundos--;
      });
    });
    timerMilisegundos = Timer.periodic(Duration(milliseconds: 1), (_) {
      setState(() {
        milisegundos--;
      });
    });
  }

  void resetTimer() async {
    setState(() {
      segundos = segundosTotais;
      milisegundos = milisegundosTotais;
    });
  }

  void pauseTimer() async {
    timer?.cancel();
    timerMilisegundos?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedNotifier,
      builder: (context, value, child) {
        carregar();
        return Container(
          width: 300,
          height: 540,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 300,
                        height: 300,
                        child: CircularProgressIndicator(
                          color: color.withAlpha(100),
                          strokeWidth: 30.0,
                          value: (milisegundos / milisegundosTotais),
                        ),
                      ),
                      Text(
                        '${(segundos ~/ 60).toString().padLeft(2, '0')}:${(segundos % 60).toString().padLeft(2, '0')}',
                        style: AppTexts.titleTexts,
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 12,
                    children: [
                      FilledButton(
                        onPressed: () {
                          if (timerRodando) {
                            pauseTimer();
                            setState(() {
                              timerRodando = false;
                            });
                            return;
                          }
                          comecarTimer();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: color.withAlpha(100),
                        ),
                        child: Text(
                          timerRodando ? 'Pause' : 'Start',
                          style: AppTexts.regularTexts,
                        ),
                      ),
                      FilledButton(
                        onPressed: () {
                          resetTimer();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: color.withAlpha(100),
                        ),
                        child: Text('Reset', style: AppTexts.regularTexts),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: 400,
                height: 546,
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha(50),
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text('Session', style: AppTexts.subtitles),
                        Icon(Icons.monitor, color: color.withAlpha(100)),
                      ],
                    ),
                    Container(
                      width: double.maxFinite,
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: color,
                      ),
                      child: Text(preset["name"], style: AppTexts.regularTexts,),
                    ),
                    Container(
                      width: double.maxFinite,
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: color,
                      ),
                      child: Text('${(segundos ~/ 60).toString().padLeft(2, '0')}:${(segundos % 60).toString().padLeft(2, '0')}', style: AppTexts.regularTexts,),
                    ),
                    Container(
                      width: double.maxFinite,
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: color,
                      ),
                      child: Text('${preset["durationMinutes"]}m', style: AppTexts.regularTexts,),
                    ),
                    Text('${(segundos / segundosTotais * 100).round()}%', style: AppTexts.regularTexts,),
                    LinearProgressIndicator(
                      color: color.withAlpha(100),
                      minHeight: 20,
                      value: segundos / segundosTotais,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
