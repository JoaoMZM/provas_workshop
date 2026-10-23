import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:project/notifiers.dart';
import 'package:project/services.dart';
import 'package:project/styles.dart';
import 'package:project/timer_screen.dart';

class MainScreen extends StatefulWidget {
  MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List presets = [];
  int selected = 0;
  bool modoAdd = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    carregarPresets();
  }

  void carregarPresets() async {
    presets = await Services.loadPresets();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha(30),
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      spacing: 8,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'WorldSkills Shangai 2026',
                          style: AppTexts.regularTexts.copyWith(
                            color: Colors.blue,
                          ),
                        ),
                        Text('Skill08 Timer', style: AppTexts.titleTexts),
                      ],
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.fullscreen)),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 450,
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
                            Text('Day Plan', style: AppTexts.subtitles),
                            Icon(Icons.timer, color: Colors.blue),
                            IconButton.filled(
                              onPressed: () async {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      height: double.maxFinite,
                                      width: 700,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          FilledButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text(
                                              'Close',
                                              style: AppTexts.regularTexts,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              IconButton(
                                                onPressed: () {},
                                                icon: Icon(
                                                  Icons.add,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              Text(
                                                'Add Countdown',
                                                style: AppTexts.titleTexts,
                                              ),
                                            ],
                                          ),
                                          CarouselSlider(
                                            items: List.generate(presets.length, (
                                              index,
                                            ) {
                                              Map preset = presets[index];
                                              String cat = preset["category"];
                                              Color color = cat == "reading"
                                                  ? Colors.cyan.withAlpha(100)
                                                  : cat == "communication"
                                                  ? Colors.orange.withAlpha(100)
                                                  : cat == "module"
                                                  ? Colors.green.withAlpha(100)
                                                  : Colors.pink.withAlpha(100);
                                              IconData icon = cat == "reading"
                                                  ? Icons.document_scanner
                                                  : cat == "communication"
                                                  ? Icons.announcement
                                                  : cat == "module"
                                                  ? Icons.flag
                                                  : Icons.auto_awesome_mosaic;
                                              return Container(
                                                width: 500,
                                                margin: EdgeInsets.only(
                                                  right: 16,
                                                ),
                                                padding: EdgeInsets.all(16),
                                                decoration: BoxDecoration(
                                                  color: color,
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(icon, color: color),
                                                    Text(
                                                      '${preset["durationMinutes"]}m',
                                                      style:
                                                          AppTexts.titleTexts,
                                                    ),
                                                    Text(
                                                      preset["name"],
                                                      style: AppTexts.subtitles,
                                                    ),
                                                    Text(
                                                      preset["category"],
                                                      style:
                                                          AppTexts.regularTexts,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }),
                                            options: CarouselOptions(
                                              enlargeCenterPage: true,
                                              height: 300,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              icon: Icon(Icons.add, color: Colors.black),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: presets.length,
                            itemBuilder: (context, index) {
                              Map preset = presets[index];
                              String cat = preset["category"];
                              Color color = cat == "reading"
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
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selected = index;
                                    selectedNotifier.value = index;
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  margin: EdgeInsets.only(bottom: 8),
                                  decoration: BoxDecoration(
                                    color: selected == index
                                        ? color
                                        : Colors.blue.withAlpha(50),
                                    border: Border.all(color: Colors.blue),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        (index + 1).toString(),
                                        style: AppTexts.regularTexts.copyWith(
                                          color: color.withAlpha(100),
                                        ),
                                      ),
                                      Icon(icon, color: color.withAlpha(100)),
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        spacing: 4,
                                        children: [
                                          Text(
                                            preset["name"],
                                            style: AppTexts.subtitles,
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text(
                                                preset["category"],
                                                style: AppTexts.regularTexts,
                                              ),
                                              Text(
                                                ' ${preset["durationMinutes"]}m'
                                                    .toString(),
                                                style: AppTexts.regularTexts,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        FilledButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Colors.black,
                                  content: Container(
                                    height: 700,
                                    width: 700,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        FilledButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text(
                                            'Close',
                                            style: AppTexts.regularTexts,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            IconButton(
                                              onPressed: () {},
                                              icon: Icon(
                                                Icons.list,
                                                color: Colors.white,
                                              ),
                                            ),
                                            Text(
                                              'Presets',
                                              style: AppTexts.titleTexts,
                                            ),
                                            FilledButton(
                                              onPressed: () {
                                                setState(() {
                                                  modoAdd = true;
                                                });
                                              },
                                              child: Row(
                                                children: [
                                                  Icon(Icons.add),
                                                  Text(
                                                    'Add',
                                                    style: AppTexts.regularTexts,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        CarouselSlider(
                                          items: List.generate(presets.length, (
                                            index,
                                          ) {
                                            Map preset = presets[index];
                                            String cat = preset["category"];
                                            Color color = cat == "reading"
                                                ? Colors.cyan.withAlpha(100)
                                                : cat == "communication"
                                                ? Colors.orange.withAlpha(100)
                                                : cat == "module"
                                                ? Colors.green.withAlpha(100)
                                                : Colors.pink.withAlpha(100);
                                            IconData icon = cat == "reading"
                                                ? Icons.document_scanner
                                                : cat == "communication"
                                                ? Icons.announcement
                                                : cat == "module"
                                                ? Icons.flag
                                                : Icons.auto_awesome_mosaic;
                                            return Container(
                                              width: 500,
                                              margin: EdgeInsets.only(
                                                right: 16,
                                              ),
                                              padding: EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                color: color,
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Icon(icon, color: color),
                                                  Text(
                                                    '${preset["durationMinutes"]}m',
                                                    style: AppTexts.titleTexts,
                                                  ),
                                                  Text(
                                                    preset["name"],
                                                    style: AppTexts.subtitles,
                                                  ),
                                                  Text(
                                                    preset["category"],
                                                    style:
                                                        AppTexts.regularTexts,
                                                  ),
                                                ],
                                              ),
                                            );
                                          }),
                                          options: CarouselOptions(
                                            enlargeCenterPage: true,
                                            height: 300,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Text(
                            'Manage Presets',
                            style: AppTexts.regularTexts,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: TimerScreen(selected: selected)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
