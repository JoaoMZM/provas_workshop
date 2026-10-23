import 'package:flutter/material.dart';
import 'package:prova01/enconding/enconding_page.dart';
import 'package:prova01/navBar_widget.dart';
import 'package:prova01/network/network_page.dart';
import 'package:prova01/notifiers.dart';
import 'package:prova01/security/security_page.dart';
import 'package:prova01/tools/tools_page.dart';

class WidgetTreet extends StatelessWidget {
  WidgetTreet({super.key});
  List pages = [SecurityPage(), EncondingPage(), NetworkPage(), ToolsPage()];
  List labels = [
    'Security & Encryption',
    'Enconding & Conversion',
    'Network Utilities',
    'General Tools',
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifer,
      builder: (context, selectedPage, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text('IT Utility ToolKit'),
            actions: [Text(labels.elementAt(selectedPage))],
          ),
          body: SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.all(16),
              child: pages.elementAt(selectedPage),
            ),
          ),
          bottomNavigationBar: NavbarWidget(),
        );
      },
    );
  }
}
