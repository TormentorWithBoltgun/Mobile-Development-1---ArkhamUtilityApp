import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arkham Utility App',

      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0b3d2e),
          brightness: Brightness.light,
        ),
        fontFamily: 'Cthulhu',
        useMaterial3: true,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050b0a),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1b5e4a),
          secondary: Color(0xFF3aa37a),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFcde8d5)),
        ),
        fontFamily: 'Cthulhu',
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: MainScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}
