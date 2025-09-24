import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ui/auth/login_screen.dart';
import 'package:untitled/ui/auth/posts/add_posts.dart';
import '../../../utils/utils.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final auth = FirebaseAuth.instance;
  final ref = FirebaseDatabase.instance.ref('Post');
  final searchFilter = TextEditingController();
  final editController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: Center(child: Text('Post Screen')),
        actions: [
          IconButton(
            onPressed: () {
              auth
                  .signOut()
                  .then((value) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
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
            icon: Icon(Icons.logout_outlined),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              controller: searchFilter,
              decoration: InputDecoration(
                hintText: 'Search',
                border: OutlineInputBorder(),
              ),
              onChanged: (String value) {
                setState(() {});
              },
            ),
          ),
          // Using FirebaseAnimatedList to show data with animation
          Expanded(
            child: FirebaseAnimatedList(
              defaultChild: Text('Loading...'),
              query: ref,
              itemBuilder: (context, snapshot, animation, index) {
                final name = snapshot.child('name').value.toString();

                if (searchFilter.text.isEmpty) {
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      title: Text(
                        snapshot.child('name').value.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('id: ${snapshot.child('id').value.toString()}'),
                          Text(
                            'Age: ${snapshot.child('age').value.toString()}',
                          ),
                          Text(
                            'Message: ${snapshot.child('message').value.toString()}',
                          ),
                        ],
                      ),
                      trailing: PopupMenuButton(
                        icon: Icon(Icons.more_vert),
                        itemBuilder:
                            (context) => [
                              PopupMenuItem(
                                value: 1,
                                child: ListTile(
                                  onTap: () {
                                    Navigator.pop(context);
                                    showMyDialog(
                                      name,
                                      snapshot.child('id').value.toString(),
                                    );
                                  },
                                  leading: Icon(Icons.edit),
                                  title: Text('Edit'),
                                ),
                              ),
                              PopupMenuItem(
                                value: 2,
                                child: ListTile(
                                  onTap: (){
                                    Navigator.pop(context);
                                    ref.child(snapshot.child('id').value.toString()).remove();
                                  },
                                  leading: Icon(Icons.delete_outline),
                                  title: Text('Delete'),
                                ),
                              ),
                            ],
                      ),
                    ),
                  );
                } else if (name.toLowerCase().contains(
                  searchFilter.text.toLowerCase().toLowerCase(),
                )) {
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      title: Text(
                        snapshot.child('name').value.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Age: ${snapshot.child('age').value.toString()}',
                          ),
                          Text(
                            'Message: ${snapshot.child('message').value.toString()}',
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return Container();
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPosts()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> showMyDialog(String name, String id) async {
    editController.text = name;
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Update'),
          content: Container(
            child: TextField(
              controller: editController,
              decoration: InputDecoration(hintText: 'Edit Here'),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                ref
                    .child(id)
                    .update({'name': editController.text.toString()})
                    .then((value) {
                      Utils.showSnackBar(
                        context,
                        'Post Updated',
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
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }
}

//
//
// SizedBox(height: 25),
// // Adding StreamBuilder to show data from Firebase Realtime Database
// Expanded(
// child: StreamBuilder(
// stream: ref.onValue, // Listen to real-time changes
// builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
// if (snapshot.connectionState == ConnectionState.waiting) {
// return Center(child: CircularProgressIndicator());
// }
//
// if (snapshot.hasError) {
// return Center(child: Text('Error: ${snapshot.error}'));
// }
//
// if (!snapshot.hasData ||
// snapshot.data!.snapshot.value == null) {
// return Center(child: Text('No data available.'));
// }
//
// Map<dynamic, dynamic> posts =
// snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
//
// // Create a list of widgets based on the data
// List<Widget> postWidgets = [];
// posts.forEach((key, value) {
// postWidgets.add(
// Card(
// margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// child: ListTile(
// title: Text(
// value['name'] ?? 'No name',
// style: TextStyle(fontWeight: FontWeight.bold),
// ),
// subtitle: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text('Age: ${value['age'] ?? 'N/A'}'),
// Text(
// 'Message: ${value['message'] ?? 'No message'}',
// ),
// ],
// ),
// ),
// ),
// );
// });
//
// return ListView(children: postWidgets);
// },
// ),
// ),
