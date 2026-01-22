import 'package:flutter/material.dart';
import 'package:instagram_clone_app/config/routes/routes.dart';
import 'package:instagram_clone_app/config/routes/routes_name.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:instagram_clone_app/features/presentations/pages/splash/login_screen_with_phone.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram clone App',
      home: MobileAuthScreen(),
      // initialRoute: RoutesName.splashScreen,
      // onGenerateRoute: Routes.generateRoute,
    );
  }
}
