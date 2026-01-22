import 'package:flutter/material.dart';
import 'package:instagram_clone_app/features/presentations/bloc/bottom_nav/navigation_bloc.dart';
import 'package:instagram_clone_app/features/presentations/pages/bottom_nav/bottom_nav_bar.dart';
import 'package:instagram_clone_app/features/presentations/pages/bottom_nav/bottom_nav_controller.dart';
import 'package:instagram_clone_app/features/presentations/pages/bottom_nav/bottom_nav_page_view.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late NavigationBloc _navigationBloc;
  late final BottomNavController _bottomNavController;

  final screens = [
    HomeScreen(),
    Container(),
    Container(),
    Container(),
    Container(),
  ];

  @override
  void initState() {
    _navigationBloc = NavigationBloc();
    _bottomNavController = BottomNavController();
    super.initState();
  }

  @override
  void dispose() {
    _navigationBloc.close();
    _bottomNavController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _navigationBloc,
      child: BlocListener<NavigationBloc, NavigationState>(
        listener: (context, state) {
          _bottomNavController.jumpToPage(state.currentIndex);
        },
        child: BlocBuilder<NavigationBloc, NavigationState>(
          buildWhen: (previous, current) =>
              previous.currentIndex != current.currentIndex,
          builder: (context, state) {
            return Scaffold(
              body: BottomNavPageView(
                controller: _bottomNavController.pageController,
                screens: screens,
              ),
              bottomNavigationBar: BottomNavBar(
                currentIndex: state.currentIndex,
                onTap: (index) {
                  _navigationBloc.add(NavigationItemSelectedEvent(index));
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
