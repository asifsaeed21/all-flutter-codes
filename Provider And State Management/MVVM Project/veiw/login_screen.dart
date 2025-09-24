import 'package:flutter/material.dart';
import 'package:shopping_carts/utils/routes/routes_name.dart';
import 'package:shopping_carts/veiw/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, RoutesNmae.home);
              // Navigator.push(context,
              //     MaterialPageRoute(builder: (context) => HomeScreen()));
            },
            child: Text('click ')),
      ),
    );
  }
}
