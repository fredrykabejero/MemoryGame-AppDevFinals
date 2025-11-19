import 'package:flutter/material.dart';
import 'theme_selection.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FlipKo!",
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE87A32), // Orange default
      ),
      home: const ThemeSelectionPage(),
    );
  }
}