import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shopping_carts/utils/routes/routes_name.dart';
import 'package:shopping_carts/veiw/home_screen.dart';
import 'package:shopping_carts/veiw/login_screen.dart';

class Routes
{
  static Route<dynamic> generateRoute(RouteSettings settings)
  {
    final arguments = settings.arguments;
    switch(settings.name)
        {
      case RoutesNmae.home:
        return MaterialPageRoute(builder: (BuildContext context) => HomeScreen());

      case RoutesNmae.login:
        return MaterialPageRoute(builder: (BuildContext context) => LoginScreen());

      default :
      return MaterialPageRoute(builder: (_){
        return Scaffold(
          body:
          Center(
            child: Text('No route Defined'),
          ),
        );
      });
    }



  }
}