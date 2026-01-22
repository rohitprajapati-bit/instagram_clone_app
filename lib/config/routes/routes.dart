import 'package:flutter/material.dart';
import 'package:instagram_clone_app/config/routes/routes_name.dart';
import 'package:instagram_clone_app/features/presentations/pages/home/home_screen.dart';
import 'package:instagram_clone_app/features/presentations/pages/login/login_screen.dart';
import 'package:instagram_clone_app/features/presentations/pages/login/phone_login_screen.dart';
import 'package:instagram_clone_app/features/presentations/pages/splash/splas_screen.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splashScreen:
        return MaterialPageRoute(builder: (_) => SplasScreen());
      case RoutesName.homeScreen:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case RoutesName.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case RoutesName.loginWithNumberScreen:
        return MaterialPageRoute(builder: (_) => PhoneLoginScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
