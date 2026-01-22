import 'package:flutter/material.dart';
import 'package:instagram_clone_app/config/routes/routes_name.dart';

class SplasScreen extends StatefulWidget {
  const SplasScreen({super.key});

  @override
  State<SplasScreen> createState() => _SplasScreenState();
}

class _SplasScreenState extends State<SplasScreen> {
  @override
  void initState() {
    navigateToHomeScreen();
    super.initState();
  }

  void navigateToHomeScreen() {
    Future.delayed(Duration(seconds: 1), () {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        RoutesName.loginWithNumberScreen,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('Splash Screen', style: TextStyle(fontSize: 30))),
        ],
      ),
    );
  }
}
