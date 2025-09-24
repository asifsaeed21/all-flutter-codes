import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mvvvm_project/veiw_model/auth_veiw_model.dart';
import 'package:mvvvm_project/veiw_model/user_veiw_model.dart';
import 'package:mvvvm_project/utils/routes/routes.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => UserVeiwModel())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MVVM Architecture',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
        ),
        initialRoute: RoutesNmae.splash,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}