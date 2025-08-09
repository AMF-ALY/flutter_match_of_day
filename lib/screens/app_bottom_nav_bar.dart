import 'package:flutter/material.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final String? username;
  const AppBottomNavBar({super.key, required this.currentIndex, this.username});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.red,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white70,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.schedule),
          label: 'Matches',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.article),
          label: 'News',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.leaderboard),
          label: 'Table',
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(
              context,
              '/home',
              arguments: username ?? 'Fan',
            );
            break;
          case 1:
            Navigator.pushReplacementNamed(context, '/matches');
            break;
          case 2:
            Navigator.pushReplacementNamed(context, '/news');
            break;
          case 3:
            Navigator.pushReplacementNamed(context, '/table');
            break;
        }
      },
    );
  }
}
