import 'dart:io';

import 'package:flutter/material.dart';
import 'package:prova01/security/aes_page.dart';
import 'package:prova01/security/fileHash_page.dart';
import 'package:prova01/security/hashGenerator_page.dart';
import 'package:prova01/security/hmac_page.dart';
import 'package:prova01/notifiers.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  List pages = [HashgeneratorPage(), FilehashPage(), AesPage(), HmacPage()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: securitySelectedPageNotifer,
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
                          securitySelectedPageNotifer.value = 0;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 0
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/hash_24dp_lucide.png'),
                              color: selectedPage != 0
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'Hash Generator',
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
                          securitySelectedPageNotifer.value = 1;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 1
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/file-text_24dp_lucide.png'),
                              color: selectedPage != 1
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'File Hash',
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
                          securitySelectedPageNotifer.value = 2;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 2
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/lock_24dp_lucide.png'),
                              color: selectedPage != 2
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'AES Encryption',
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
                          securitySelectedPageNotifer.value = 3;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 3
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/key_24dp_lucide.png'),
                              color: selectedPage != 3
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'HMAC',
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
