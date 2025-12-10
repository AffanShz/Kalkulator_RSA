import 'package:flutter/material.dart';
// import '../../../../core/theme/theme.dart';
import '../pages/modulo_screen.dart';
import '../pages/key_finder_screen.dart';
import '../pages/text_encryption_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ModuloScreen(),
    KeyFinderScreen(),
    TextEncryptionScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            activeIcon: Icon(Icons.calculate),
            label: 'Modulo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.vpn_key_outlined),
            activeIcon: Icon(Icons.vpn_key),
            label: 'Key Finder',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lock_outlined),
            activeIcon: Icon(Icons.lock),
            label: 'Encrypt Text',
          ),
        ],
      ),
    );
  }
}
