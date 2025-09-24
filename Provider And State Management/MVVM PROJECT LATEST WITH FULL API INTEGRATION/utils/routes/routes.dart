import 'package:flutter/material.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';
import 'package:mvvvm_project/veiw/home_screen.dart';
import 'package:mvvvm_project/veiw/login_screen.dart';
import 'package:mvvvm_project/veiw/signup_veiw.dart';
import 'package:mvvvm_project/veiw/splash_veiw.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case RoutesNmae.splash:
        return MaterialPageRoute(builder: (_) => const SplashVeiw());

      case RoutesNmae.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case RoutesNmae.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case RoutesNmae.signup:
        return MaterialPageRoute(builder: (_) => const SignupVeiw());
      default:
      // For debugging unknown routes
        debugPrint('⚠️ Unknown route: ${settings.name}');
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                'No route defined',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
    }
  }
}
