import 'package:flutter/material.dart';

class BottomNavController {

  final PageController pageController = PageController();

  void jumpToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void dispose() {
    pageController.dispose();
  }

}
