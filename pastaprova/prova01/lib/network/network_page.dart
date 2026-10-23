import 'dart:io';

import 'package:flutter/material.dart';
import 'package:prova01/network/cidr_page.dart';
import 'package:prova01/network/ip_page.dart';
import 'package:prova01/network/port_page.dart';
import 'package:prova01/security/aes_page.dart';
import 'package:prova01/security/fileHash_page.dart';
import 'package:prova01/security/hashGenerator_page.dart';
import 'package:prova01/security/hmac_page.dart';
import 'package:prova01/notifiers.dart';

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  List pages = [CidrPage(), IpPage(), PortPage()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: networkSelectedPageNotifer,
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
                          networkSelectedPageNotifer.value = 0;
                        },

                        style: FilledButton.styleFrom(
                          backgroundColor: selectedPage == 0
                              ? Colors.black
                              : Colors.white,
                        ),
                        child: Row(
                          children: [
                            ImageIcon(
                              AssetImage('assets/globe_24dp_lucide.png'),
                              color: selectedPage != 0
                                  ? Colors.black
                                  : Colors.white,
                            ),

                            Text(
                              'CIDR',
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
                          networkSelectedPageNotifer.value = 1;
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
                              AssetImage('assets/calculator_24dp_lucide.png'),
                              color: selectedPage != 1
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'IP Calc',
                              style: TextStyle(
                                color: selectedPage != 1
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FilledButton(
                        onPressed: () {
                          networkSelectedPageNotifer.value = 2;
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
                              AssetImage('assets/wifi_24dp_lucide.png'),
                              color: selectedPage != 2
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            Text(
                              'Port',
                              style: TextStyle(
                                color: selectedPage != 2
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
