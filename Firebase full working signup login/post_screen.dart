import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ui/auth/login_screen.dart';

import '../../../utils/utils.dart';
class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}
class _PostScreenState extends State<PostScreen> {
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Center(child: Text('Post Screen')),
        actions: [IconButton(onPressed: (){
          auth.signOut().then((value){
            Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
          }).onError((error , stackTrace){ Utils.showSnackBar(
            context,
            'Error: ${error.toString()}',
            backgroundColor: Colors.red,
          );});
        }, icon: Icon(Icons.logout_outlined),),
        SizedBox(width: 20,)],
      ),
    );
  }
}
