import 'package:flutter/material.dart';
import 'package:prova/notifiers.dart';

class BarWidget extends StatelessWidget {
  const BarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return Container(
          height: double.maxFinite,
          width: 200,
          decoration: BoxDecoration(border: Border.all()),
          child: Column(
            children: [
              ListTile(
                selected: selectedPage == 0,
                selectedTileColor: Colors.black.withAlpha(20),
                title: Text('Dashboard'),
                onTap: () {
                  selectedPageNotifier.value = 0;
                },
              ),
              ListTile(
                selected: selectedPage == 1,
                selectedTileColor: Colors.black.withAlpha(20),
                title: Text('TP'),
                onTap: () {
                  selectedPageNotifier.value = 1;
                },
              ),
              ListTile(
                selected: selectedPage == 2,
                selectedTileColor: Colors.black.withAlpha(20),
                title: Text('Mark'),
                onTap: () {
                  selectedPageNotifier.value = 2;
                },
              ),
              ListTile(
                selected: selectedPage == 3,
                selectedTileColor: Colors.black.withAlpha(20),
                title: Text('Result'),
                onTap: () {
                  selectedPageNotifier.value = 3;
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
