import 'package:flutter/material.dart';
import 'package:prova01/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifer,
      builder: (context, selectedPage, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(
              icon: ImageIcon(
                AssetImage('assets/shield_24dp_lucide.png'),
                size: 24,
              ),
              label: 'Security',
            ),
            NavigationDestination(
              icon: ImageIcon(
                AssetImage('assets/code2_24dp_lucide.png'),
                size: 24,
              ),
              label: 'Enconding',
            ),
            NavigationDestination(
              icon: ImageIcon(
                AssetImage('assets/network_24dp_lucide.png'),
                size: 24,
              ),
              label: 'Network',
            ),
            NavigationDestination(
              icon: ImageIcon(
                AssetImage('assets/wrench_24dp_lucide.png'),
                size: 24,
              ),
              label: 'Tools',
            ),
          ],
          onDestinationSelected: (value) {
            selectedPageNotifer.value = value;
          },
          selectedIndex: selectedPage,
        );
      },
    );
  }
}
