import 'dart:io';

import 'package:flutter/material.dart';
import 'package:prova01/security/aes_page.dart';
import 'package:prova01/security/fileHash_page.dart';
import 'package:prova01/security/hashGenerator_page.dart';
import 'package:prova01/security/hmac_page.dart';
import 'package:prova01/notifiers.dart';
import 'package:prova01/tools/password_page.dart';
import 'package:prova01/tools/random_page.dart';
import 'package:prova01/tools/regex_page.dart';
import 'package:prova01/tools/uuid_page.dart';

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});

  @override
  State<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends State<ToolsPage> {
  List pages = [PasswordPage(), UuidPage(), RegexPage(), RandomPage()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: toolsSelectedPageNotifer,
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
                          toolsSelectedPageNotifer.value = 0;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 0
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/key-round_24dp_lucide.png'),
                              color: selectedPage != 0
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'Password',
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
                          toolsSelectedPageNotifer.value = 1;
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
                              AssetImage('assets/fingerprint_24dp_lucide.png'),
                              color: selectedPage != 1
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'UUID',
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
                          toolsSelectedPageNotifer.value = 2;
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
                              AssetImage('assets/file-search_24dp_lucide.png'),
                              color: selectedPage != 2
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'Regex Tester',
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
                          toolsSelectedPageNotifer.value = 3;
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
                              AssetImage('assets/dices_24dp_lucide.png'),
                              color: selectedPage != 3
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'Random #',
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
