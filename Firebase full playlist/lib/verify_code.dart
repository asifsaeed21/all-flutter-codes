import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ui/auth/posts/post_screen.dart';

import '../../utils/utils.dart';
import '../../widgets/round_button.dart';
class VerifyCode extends StatefulWidget {
  final String verificationId;
  const VerifyCode({super.key , required this.verificationId});

  @override
  State<VerifyCode> createState() => _VerifyCodeState();
}

class _VerifyCodeState extends State<VerifyCode> {
  bool loading = false;
  final verifitcationCOdeController = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Center(child: Text('Verify')),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 50),
            TextFormField(
              controller: verifitcationCOdeController,
              decoration: InputDecoration(hintText: '6 Digit Code'),
            ),
            SizedBox(height: 80),
            RoundButton(
              title: 'Verify',
              loading: loading,
              onTap: () async{
                setState(() {
                  loading = true;
                });
                final credential = PhoneAuthProvider.credential(verificationId: widget.verificationId,
                    smsCode: verifitcationCOdeController.text.toString());

                try{
                  await auth.signInWithCredential(credential);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PostScreen()));
                }
                catch(e){ setState(() {
                  loading = false;
                });

                Utils.showSnackBar(
                  context,
                  'Error: ${e.toString()}',
                  backgroundColor: Colors.red,
                );
                }
                }),
          ],
        ),
      ),
    );
  }
}
