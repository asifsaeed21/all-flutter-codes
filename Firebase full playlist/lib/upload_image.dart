import 'dart:io';
import 'dart:math';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:untitled/widgets/round_button.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;

import '../utils/utils.dart';

class UploadImage extends StatefulWidget {
  const UploadImage({super.key});

  @override
  State<UploadImage> createState() => _UploadImageState();
}

class _UploadImageState extends State<UploadImage> {

  bool loading = false;
  File? _image;
  final picker = ImagePicker();
  firebase_storage.FirebaseStorage storage = firebase_storage.FirebaseStorage.instance;
  DatabaseReference databaseRef = FirebaseDatabase.instance.ref('Post');
  Future getImageGallery()async{
    final pickedFile = await picker.pickImage(source: ImageSource.gallery , imageQuality: 70);
    setState(() {
      if(pickedFile!= null)
      {
        _image = File(pickedFile.path);
      }
      else
      {
        print('No image picked');
      }
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
        title: const Text('Upload Image '),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: InkWell(
                onTap: (){
                  getImageGallery();
                },
                child: Container(
                    decoration: BoxDecoration(border:Border.all(
                      color: Colors.black
                    )),
                    height: 200, width: 200, child: _image != null ?  Image.file(_image!.absolute): Center(child: Icon(Icons.image))),
              ),
            ),
          ),
          SizedBox(height: 30,),
          RoundButton(title: 'Upload Image',loading: loading, onTap: ()async{
            setState(() {
              loading = true;
            });
            firebase_storage.Reference ref = firebase_storage.FirebaseStorage.instance.ref('/foldername'+DateTime.now().millisecondsSinceEpoch.toString());
            firebase_storage.UploadTask uploadTask = ref.putFile(_image!.absolute);

             Future.value(uploadTask).then((value) async{
              var newurl = await ref.getDownloadURL();
              databaseRef.child('1').set({
                'id': '1212',
                'title': newurl.toString()
              }).then((value){
                setState(() {
                  loading = false;
                });
                Utils.showSnackBar(
                  context,
                  'Uploaded',
                  backgroundColor: Colors.green,
                );
              }).onError((error , stackTrace){setState(() {
                loading = false;
              });});
              setState(() {
                loading = false;
              });
            }).onError((error , stackTrace){ Utils.showSnackBar(
              context,
              'Error: ${e.toString()}',
              backgroundColor: Colors.red,
            );
             setState(() {
               loading = false;
             });});


          }),
        ],
      ),
    );
  }
}
