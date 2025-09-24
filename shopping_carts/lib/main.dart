import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_carts/providers/auth_provider.dart';
import 'package:shopping_carts/providers/count_provider.dart';
import 'package:shopping_carts/providers/example_one_provider.dart';
import 'package:shopping_carts/providers/favourite_provider.dart';
import 'package:shopping_carts/providers/theme_changer.dart';
import 'package:shopping_carts/screen/count_example.dart';
import 'package:shopping_carts/screen/dark_theme.dart';
import 'package:shopping_carts/screen/example_one_screen.dart';
import 'package:shopping_carts/screen/favourite/favourite_screen.dart';
import 'package:shopping_carts/screen/lgoin_screen.dart';
import 'package:shopping_carts/screen/value_notify_listner.dart';
import 'package:shopping_carts/why_provider.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => ExampleoneProvider()),
        ChangeNotifierProvider(create: (_) => FavouriteItemProvider()),
        ChangeNotifierProvider(create: (_) => ThemeChanger()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],


      child: Builder(builder: (BuildContext context)
      {
        final themeChanger = Provider.of<ThemeChanger>(context);
        return MaterialApp(
          themeMode: themeChanger.thememode ,
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.red,
          ),
          debugShowCheckedModeBanner: false,
          darkTheme: ThemeData(
            brightness: Brightness.dark,
          ),
          home: Scaffold(
            backgroundColor: Colors.blue,
          ),
        );
      })
    );
  }
}