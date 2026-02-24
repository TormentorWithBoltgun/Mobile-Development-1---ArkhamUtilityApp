import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'quiz/quiz_list_screen.dart';
import 'weather_screen.dart';
import 'settings_screen.dart';

class MainScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const MainScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  void _selectScreen(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
  }) {
    final bool isSelected = _currentIndex == index;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
      onTap: () {
        _selectScreen(index);
        Navigator.pop(context); // sulje Drawer
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      const HomeScreen(),
      const QuizListScreen(),
      const WeatherScreen(),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arkham Utility App'),
      ),

      //Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
             DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 32, color: Colors.black87),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Investigator',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            _buildDrawerItem(icon: Icons.home, title: 'Etusivu', index: 0),
            _buildDrawerItem(icon: Icons.quiz, title: 'Mytologia', index: 1),
            _buildDrawerItem(icon: Icons.cloud, title: 'Enteet', index: 2),
            _buildDrawerItem(icon: Icons.settings, title: 'Asetukset', index: 3),
          ],
        ),
      ),

      // Body
      body: _screens[_currentIndex],

      // BottomNavBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _selectScreen,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Etusivu'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Mytologia'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: 'Enteet'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Asetukset'),
        ],
      ),
    );
  }
}
