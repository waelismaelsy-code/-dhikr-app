import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/prayer/prayer_times_screen.dart';
import '../screens/quran/quran_home_screen.dart';
import '../screens/adhkar/adhkar_list_screen.dart';
import '../screens/settings/settings_screen.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  final _screens = const [
    HomeScreen(),
    PrayerTimesScreen(),
    QuranHomeScreen(),
    AdhkarListScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time_rounded), label: 'الصلاة'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'القرآن'),
          BottomNavigationBarItem(icon: Icon(Icons.self_improvement_rounded), label: 'الأذكار'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'الإعدادات'),
        ],
      ),
    );
  }
}
