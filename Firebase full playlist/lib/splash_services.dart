import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled/ui/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ui/auth/posts/post_screen.dart';
import 'package:untitled/ui/upload_image.dart';

import '../ui/firestore/firestore_list_screen.dart';

class SplashServices {
  void isLogin(BuildContext context) {

    final auth  = FirebaseAuth.instance;
    final user = auth.currentUser;

    if(user != null)
      {Timer(const Duration(seconds: 3), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => FirestoreListScreen()),
        // is mei uploadImage ki jgha FirestoreListScreen lga diya ti firestore py data receive hoga
        //   is mei FirestoreListScreen ki jgha PostScreen lga diya to firebase sy data save hoga firestore sy nhi
        );
      });}
    else
      {Timer(const Duration(seconds: 3), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      });}

  }
}