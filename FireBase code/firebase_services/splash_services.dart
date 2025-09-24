import 'dart:async';

import 'package:firebasesetup/ui/auth/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SplashServices
{
  void islogin(BuildContext context)
  {
    Timer(Duration(seconds: 3) , () =>Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen())));
  }
}