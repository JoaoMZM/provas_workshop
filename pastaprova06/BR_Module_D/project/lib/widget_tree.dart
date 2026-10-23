import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project/bar_widget.dart';
import 'package:project/home_page.dart';
import 'package:project/notifiers.dart';
import 'package:project/profile_page.dart';
import 'package:project/tickets_page.dart';

class WidgetTree extends StatelessWidget {
  WidgetTree({super.key});
  final List pages = [HomePage(), TicketsPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return Scaffold(body: pages.elementAt(selectedPage), bottomNavigationBar: BarWidget(),);
      },
    );
  }
}
