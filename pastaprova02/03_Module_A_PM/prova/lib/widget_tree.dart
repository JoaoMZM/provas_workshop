import 'package:flutter/material.dart';
import 'package:prova/bar_widget.dart';
import 'package:prova/dashboard_screen.dart';
import 'package:prova/mark_screen.dart';
import 'package:prova/marks_screen.dart';
import 'package:prova/notifiers.dart';
import 'package:prova/results_screen.dart';
import 'package:prova/tp_screen.dart';

class WidgetTree extends StatelessWidget {
  WidgetTree({super.key});
  final List pages = [
    DashboardScreen(),
    TpScreen(),
    MarksScreen(),
    ResultsScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return Scaffold(
          body: Row(
            children: [
              BarWidget(),
              Expanded(child: pages.elementAt(selectedPage)),
            ],
          ),
        );
      },
    );
  }
}
