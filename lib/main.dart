import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/home_screen.dart';
import 'package:instagram_clone_app/features/presentations/pages/bottom_nav/main_navigation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram clone App',
      home: const MainNavigationScreen(),
    );
  }
}
