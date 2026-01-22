import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_clone_app/features/presentations/bloc/bottom_nav/navigation_bloc.dart';

class BottomNavPageView extends StatelessWidget {
  final PageController controller;
  final List<Widget> screens;

  const BottomNavPageView({
    super.key,
    required this.controller,
    required this.screens,
  });

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      onPageChanged: (index) {
        context.read<NavigationBloc>().add(NavigationPageSwiped(index));
      },
      children: screens,
    );
  }
}
