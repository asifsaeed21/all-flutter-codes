import 'package:flutter/material.dart';
import 'package:shopping_carts/utils/routes/routes.dart';
import 'package:shopping_carts/utils/routes/routes_name.dart';
import 'package:shopping_carts/veiw/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     initialRoute: RoutesNmae.login,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}
