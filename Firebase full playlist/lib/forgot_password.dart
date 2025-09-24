import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/widgets/round_button.dart';

import '../utils/utils.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailcontroller = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Forgot Password',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(hintText: 'Email'),
            ),
            SizedBox(height: 40),
            RoundButton(
              title: 'Forgot',
              onTap: () {
                auth
                    .sendPasswordResetEmail(
                      email: emailcontroller.text.toString(),
                    )
                    .then((value) {
                      Utils.showSnackBar(
                        context,
                        'We have sent u an email ! to recpver password , pleae check email',
                        backgroundColor: Colors.green,
                      );
                    })
                    .onError((error, stackTrace) {
                      Utils.showSnackBar(
                        context,
                        'Error: ${error.toString()}',
                        backgroundColor: Colors.red,
                      );
                    });
              },
            ),
          ],
        ),
      ),
    );
  }
}
