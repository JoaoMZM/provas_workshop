import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project/AppTexts.dart';
import 'package:project/services.dart';

class BooksPage extends StatefulWidget {
  const BooksPage({super.key});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  List selecteds = [];
  List books = [];
  bool sorted = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readJson();
  }

  void readJson() async {
    final reponse = await rootBundle.loadString('assets/data/books.json');
    List data = await jsonDecode(reponse);
    selecteds = await Services.loadBooks();
    data.sort((a, b) => a["id"].compareTo(b["id"]));
    setState(() {
      books = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: double.maxFinite,
              width: double.maxFinite,
              child: Image.asset(
                'assets/images/parchment.png',
                fit: BoxFit.fitHeight,
              ),
            ),
            Column(
              children: [
                Text(
                  'Which book would you like to see question from?',
                  style: AppTexts.titles,
                ),
                IconButton.filled(
                  onPressed: () {
                    if (sorted) {
                      setState(() {
                        sorted = false;
                        books = books.reversed.toList();
                      });
                    } else {
                      setState(() {
                        sorted = true;
                        books.sort((a, b) => a["id"].compareTo(b["id"]));
                      });
                    }
                  },
                  icon: Icon(Icons.arrow_downward),
                ),
                if (selecteds.isEmpty)
                  Text(
                    'You must select at least one book',
                    style: AppTexts.subtitles,
                  ),
                Expanded(
                  child: GridView.builder(
                    itemCount: books.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      bool selected = selecteds.contains(books[index]["id"]);
                      bool inativo = books[index]["status"] == "inactive";
                      return GestureDetector(
                        onTap: () async {
                          if (inativo) {
                            await showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text(
                                    'Please purchase this book first.',
                                    style: AppTexts.titles,
                                  ),
                                );
                              },
                            );
                            return;
                          }
                          if (selected) {
                            selecteds.remove(books[index]["id"]);
                            await Services.saveBooks(selecteds);
                            selecteds = await Services.loadBooks();
                            setState(() {});
                          } else {
                            selecteds.add(books[index]["id"]);
                            await Services.saveBooks(selecteds);
                            selecteds = await Services.loadBooks();
                            setState(() {});
                          }
                        },
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Opacity(
                              opacity: inativo ? 0.6 : 1.0,
                              child: Image.asset(
                                'assets/images/${books[index]["image"]}.jpeg',
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                if (selected) {
                                  selecteds.remove(books[index]["id"]);
                                  await Services.saveBooks(selecteds);
                                  selecteds = await Services.loadBooks();
                                  setState(() {});
                                } else {
                                  selecteds.add(books[index]["id"]);
                                  await Services.saveBooks(selecteds);
                                  selecteds = await Services.loadBooks();
                                  setState(() {});
                                }
                              },
                              icon: Icon(
                                Icons.check_circle,
                                color: selected ? Colors.green : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Done', style: AppTexts.regularTexts),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
