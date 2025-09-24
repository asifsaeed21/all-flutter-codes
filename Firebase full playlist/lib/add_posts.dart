import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:untitled/widgets/round_button.dart';
import '../../../utils/utils.dart';

class AddPosts extends StatefulWidget {
  const AddPosts({super.key});

  @override
  State<AddPosts> createState() => _AddPostsState();
}

class _AddPostsState extends State<AddPosts> {
  bool loading = false;
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final messageController = TextEditingController();
  final databaseRef = FirebaseDatabase.instance.ref('Post');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Center(child: Text('Add User Details')),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Enter Details Below',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'Enter Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter Age',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: messageController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Enter a Message',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            RoundButton(
              title: 'Add',
              loading: loading,
              onTap: () {
                setState(() {
                  loading = true;
                });

                String id = DateTime.now().millisecondsSinceEpoch.toString();

                databaseRef
                    .child(id)
                    .set({
                      'id': id,
                      'name': nameController.text.toString(),
                      'age': ageController.text.toString(),
                      'message': messageController.text.toString(),
                    })
                    .then((value) {
                      Utils.showSnackBar(
                        context,
                        'User Added Successfully!',
                        backgroundColor: Colors.green,
                      );
                      setState(() {
                        loading = false;
                      });
                    })
                    .onError((error, stackTrace) {
                      Utils.showSnackBar(
                        context,
                        'Error: ${error.toString()}',
                        backgroundColor: Colors.red,
                      );
                      setState(() {
                        loading = false;
                      });
                    });
              },
            ),
          ],
        ),
      ),
    );
  }


}
