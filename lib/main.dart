import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/dua_finder_screen.dart';

void main() {
  runApp(const DuaFinderApp());
}

class DuaFinderApp extends StatelessWidget {
  const DuaFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hafiz - Dua Finder',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const DuaFinderScreen(),
    );
  }
}
