import 'package:edu_jp2026_mb_pm/discover_screen.dart';
import 'package:edu_jp2026_mb_pm/favs_screen.dart';
import 'package:edu_jp2026_mb_pm/navbar_widget.dart';
import 'package:edu_jp2026_mb_pm/notifiers.dart';
import 'package:edu_jp2026_mb_pm/profile_screen.dart';
import 'package:flutter/material.dart';

class WidgetTree extends StatelessWidget {
  WidgetTree({super.key});
  final List pages = [DiscoverScreen(), FavsScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return Scaffold(
          body: pages.elementAt(selectedPage),
          bottomNavigationBar: NavbarWidget(),
        );
      },
    );
  }
}
