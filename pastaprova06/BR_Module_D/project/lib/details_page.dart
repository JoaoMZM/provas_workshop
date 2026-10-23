import 'dart:convert';
import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:project/book_page.dart';
import 'package:project/overview_page.dart';
import 'package:project/seatmap_page.dart';

class DetailsPage extends StatefulWidget {
  final String id;
  DetailsPage({super.key, required this.id});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int selectedPage = 0;
  List pages = [OverviewPage(), SeatmapPage()];
  Map match = {};
  List matches = [];
  List selecteds = [];
  List amenities = [];
  List seatSelected = [];
  bool confirmBook = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController fullName = TextEditingController();
  TextEditingController passport = TextEditingController();
  bool pass = false;
  bool bundle = false;
  List methods = ["Credit Card", "PayPal", "Bank Transfer"];
  String methodSelected = "Credit Card";
  num total = 0;
  @override
  void initState() {
    super.initState();
    readJson();
  }

  void readJson() async {
    final response = await rootBundle.loadString('assets/goalpass.json');
    List data = await jsonDecode(response)["matches"];
    setState(() {
      matches = data;
      match = matches.firstWhere((m) => m["id"] == widget.id);
      amenities = match["overview"]["amenities"];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (confirmBook) {
      return Scaffold(
        appBar: AppBar(title: Text('Booking Confirm')),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16,
                    children: [
                      Text('You are going to book:'),
                      Text('Match name: ${match["overview"]["description"]}'),
                      Text('Stadium: ${match["stadium"]}'),
                      Text('Seats: '),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(seatSelected.length, (index) {
                          return Expanded(
                            child: Text(
                              seatSelected[index],
                              overflow: TextOverflow.clip,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                Text('Fan Details'),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: fullName,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text('Full Name'),
                        ),
                        maxLength: 40,
                        validator: (value) {
                          if (value == null || value.length < 2) {
                            return '';
                          }
                        },
                      ),
                      TextFormField(
                        controller: passport,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text('Passport Number'),
                        ),
                        maxLength: 40,
                        validator: (value) {
                          final regex = RegExp(r'{A-Z}{1}{0-9}{7}');
                          if (value == null || regex.hasMatch(value)) {
                            return '';
                          }
                        },
                      ),

                      Row(
                        children: [
                          Text('Fan Zone Pass?'),
                          Switch(
                            value: pass,
                            onChanged: (value) {
                              if (pass == true) {
                                total -= 20;
                              } else {
                                total += 20;
                              }
                              setState(() {
                                pass = value;
                              });
                            },
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Merchandise bundle?'),
                          Switch(
                            value: bundle,
                            onChanged: (value) {
                              if (bundle == true) {
                                total -= 50;
                              } else {
                                total += 50;
                              }
                              setState(() {
                                bundle = value;
                              });
                            },
                          ),
                        ],
                      ),
                      ...List.generate(methods.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              methodSelected == methods[index];
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                height: 24,
                                width: 24,
                                decoration: BoxDecoration(
                                  border: Border.all(),
                                  shape: BoxShape.circle,
                                  color: methodSelected == methods[index]
                                      ? Colors.blue
                                      : Colors.white,
                                ),
                              ),
                              Text(methods[index]),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Text('Price $total\$'),
                FilledButton(onPressed: () {
                  Navigator.pop(context);
                }, child: Text('Confirm booking'))
              ],
            ),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('Match Details')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            selectedPage = 0;
                          });
                        },
                        child: Text(
                          'OverView',
                          style: TextStyle(
                            fontWeight: selectedPage == 0
                                ? FontWeight.bold
                                : null,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      if (selectedPage == 0)
                        Container(width: 100, height: 2, color: Colors.black),
                    ],
                  ),

                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            selectedPage = 1;
                          });
                        },
                        child: Text(
                          'Seat Map',
                          style: TextStyle(
                            fontWeight: selectedPage == 1
                                ? FontWeight.bold
                                : null,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      if (selectedPage == 1)
                        Container(width: 100, height: 2, color: Colors.black),
                    ],
                  ),
                ],
              ),
              selectedPage == 0
                  ? Expanded(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                width: 110,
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
                                      (match["seatMap"]["A"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'FREE',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["B"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'FREE',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["C"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'FREE',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["D"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'FREE',
                                                  )
                                                  .toList()
                                                  .length)
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 110,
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
                                      (match["seatMap"]["A"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'TAKEN',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["B"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'TAKEN',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["C"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'TAKEN',
                                                  )
                                                  .toList()
                                                  .length +
                                              match["seatMap"]["D"]
                                                  .where(
                                                    (m) =>
                                                        m["status"] == 'TAKEN',
                                                  )
                                                  .toList()
                                                  .length)
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 110,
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
                                      match["seatMap"]["VIP"]
                                          .where((m) => m["status"] == "FREE")
                                          .toList()
                                          .length
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Text('Pricing'),
                          ...List.generate(4, (index) {
                            Map category =
                                match["overview"]["categories"][index];

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(category["name"]),
                                Text('${category["price"]}.00'),
                              ],
                            );
                          }),
                          ...List.generate(amenities.length, (index) {
                            String amenitie = amenities[index];
                            bool selected = selecteds.contains(amenitie);
                            return GestureDetector(
                              onTap: () {
                                if (selected) {
                                  setState(() {
                                    selecteds.remove(amenitie);
                                  });
                                } else {
                                  setState(() {
                                    selecteds.add(amenitie);
                                  });
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.all(8),
                                margin: EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: selected ? Colors.black : Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(),
                                ),
                                child: Text(
                                  amenitie,
                                  style: TextStyle(
                                    color: !selected
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            );
                          }),
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                selectedPage = 1;
                              });
                            },
                            child: Text('Select Seats'),
                          ),
                        ],
                      ),
                    )
                  : Expanded(
                      child: Column(
                        spacing: 16,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('Free'),
                              Container(
                                height: 24,
                                width: 24,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(),
                                ),
                              ),
                              Text('Taken'),
                              Container(
                                height: 24,
                                width: 24,
                                color: Colors.grey,
                              ),
                              Text('Selected'),
                              Container(
                                height: 24,
                                width: 24,
                                color: Colors.black,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              match["seatMap"]["VIP"].length,
                              (index) {
                                Map seat = match["seatMap"]["VIP"][index];
                                bool isTaken = seat["status"] == "TAKEN";
                                bool isSelected = seatSelected.contains(
                                  seat["id"],
                                );
                                return GestureDetector(
                                  onTap: () {
                                    if (isTaken) return;
                                    if (seatSelected.length >= 6) return;
                                    if (isSelected) {
                                      setState(() {
                                        seatSelected.remove(seat["id"]);
                                        total -=
                                            match["overview"]["categories"][3]["price"];
                                      });
                                    } else {
                                      setState(() {
                                        seatSelected.add(seat["id"]);
                                        total +=
                                            match["overview"]["categories"][3]["price"];
                                      });
                                    }
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: isTaken
                                          ? Colors.grey
                                          : isSelected
                                          ? Colors.black
                                          : Colors.white,
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      seat["id"],
                                      style: TextStyle(
                                        color: !isSelected
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(match["seatMap"]["A"].length, (
                              index,
                            ) {
                              Map seat = match["seatMap"]["A"][index];
                              bool isTaken = seat["status"] == "TAKEN";
                              bool isSelected = seatSelected.contains(
                                seat["id"],
                              );
                              return GestureDetector(
                                onTap: () {
                                  if (isTaken) return;
                                  if (seatSelected.length >= 6) return;
                                  if (isSelected) {
                                    setState(() {
                                      seatSelected.remove(seat["id"]);
                                      total -=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  } else {
                                    setState(() {
                                      seatSelected.add(seat["id"]);
                                      total +=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  }
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: isTaken
                                        ? Colors.grey
                                        : isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    border: Border.all(),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    seat["id"],
                                    style: TextStyle(
                                      color: !isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(match["seatMap"]["B"].length, (
                              index,
                            ) {
                              Map seat = match["seatMap"]["B"][index];
                              bool isTaken = seat["status"] == "TAKEN";
                              bool isSelected = seatSelected.contains(
                                seat["id"],
                              );
                              return GestureDetector(
                                onTap: () {
                                  if (isTaken) return;

                                  if (isSelected) {
                                    setState(() {
                                      seatSelected.remove(seat["id"]);
                                      total -=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  } else {
                                    if (seatSelected.length >= 6) return;
                                    setState(() {
                                      seatSelected.add(seat["id"]);
                                    });
                                    total +=
                                        match["overview"]["categories"][1]["price"];
                                  }
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: isTaken
                                        ? Colors.grey
                                        : isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    border: Border.all(),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    seat["id"],
                                    style: TextStyle(
                                      color: !isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(match["seatMap"]["C"].length, (
                              index,
                            ) {
                              Map seat = match["seatMap"]["C"][index];
                              bool isTaken = seat["status"] == "TAKEN";
                              bool isSelected = seatSelected.contains(
                                seat["id"],
                              );
                              return GestureDetector(
                                onTap: () {
                                  if (isTaken) return;
                                  if (seatSelected.length >= 6) return;
                                  if (isSelected) {
                                    setState(() {
                                      seatSelected.remove(seat["id"]);
                                      total -=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  } else {
                                    setState(() {
                                      seatSelected.add(seat["id"]);
                                      total +=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  }
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: isTaken
                                        ? Colors.grey
                                        : isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    border: Border.all(),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    seat["id"],
                                    style: TextStyle(
                                      color: !isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(match["seatMap"]["D"].length, (
                              index,
                            ) {
                              Map seat = match["seatMap"]["D"][index];
                              bool isTaken = seat["status"] == "TAKEN";
                              bool isSelected = seatSelected.contains(
                                seat["id"],
                              );
                              return GestureDetector(
                                onTap: () {
                                  if (isTaken) return;
                                  if (seatSelected.length >= 6) return;
                                  if (isSelected) {
                                    setState(() {
                                      seatSelected.remove(seat["id"]);
                                      total -=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  } else {
                                    setState(() {
                                      seatSelected.add(seat["id"]);
                                      total +=
                                          match["overview"]["categories"][1]["price"];
                                    });
                                  }
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: isTaken
                                        ? Colors.grey
                                        : isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    border: Border.all(),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    seat["id"],
                                    style: TextStyle(
                                      color: !isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(seatSelected.length, (
                              index,
                            ) {
                              return Expanded(
                                child: Text(
                                  seatSelected[index],
                                  overflow: TextOverflow.clip,
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
              if (seatSelected.isNotEmpty)
                FilledButton(
                  onPressed: () {
                    setState(() {
                      confirmBook = true;
                    });
                  },
                  child: Text('Confirm Seats'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}