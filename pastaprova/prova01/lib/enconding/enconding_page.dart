import 'dart:io';

import 'package:flutter/material.dart';
import 'package:prova01/enconding/ascii_page.dart';
import 'package:prova01/enconding/number_page.dart';
import 'package:prova01/enconding/url_page.dart';
import 'package:prova01/enconding/base_page.dart';
import 'package:prova01/notifiers.dart';

class EncondingPage extends StatefulWidget {
  const EncondingPage({super.key});

  @override
  State<EncondingPage> createState() => _EncondingPageState();
}

class _EncondingPageState extends State<EncondingPage> {
  List pages = [BasePage(), UrlPage(), NumberPage(), AsciiPage()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: encondingSelectedPageNotifer,
      builder: (context, selectedPage, child) {
        return Scaffold(
          body: Column(
            children: [
              SizedBox(width: double.maxFinite),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: () {
                          encondingSelectedPageNotifer.value = 0;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 0
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/binary_24dp_lucide.png'),
                              color: selectedPage != 0
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'Base64',
                              style: TextStyle(
                                color: selectedPage != 0
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FilledButton(
                        onPressed: () {
                          encondingSelectedPageNotifer.value = 1;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 1
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageIcon(
                              AssetImage('assets/link-2_24dp_lucide.png'),
                              color: selectedPage != 1
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'URL Enconding',
                              style: TextStyle(
                                color: selectedPage != 1
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: () {
                          encondingSelectedPageNotifer.value = 2;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 2
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageIcon(
                              AssetImage('assets/file-text_24dp_lucide.png'),
                              color: selectedPage != 2
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'Number Base',
                              style: TextStyle(
                                color: selectedPage != 2
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FilledButton(
                        onPressed: () {
                          encondingSelectedPageNotifer.value = 3;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 3
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageIcon(
                              AssetImage('assets/type_24dp_lucide.png'),
                              color: selectedPage != 3
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'ASCII / HEX',
                              style: TextStyle(
                                color: selectedPage != 3
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: pages.elementAt(selectedPage),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
