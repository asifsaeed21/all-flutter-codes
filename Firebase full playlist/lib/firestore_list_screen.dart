import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart';
import '../auth/login_screen.dart';
import 'add_firestore_data.dart';

class FirestoreListScreen extends StatefulWidget {
  const FirestoreListScreen({super.key});

  @override
  State<FirestoreListScreen> createState() => _FirestoreListScreenState();
}

class _FirestoreListScreenState extends State<FirestoreListScreen> {
  final auth = FirebaseAuth.instance;

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final messageController = TextEditingController();
  final searchController = TextEditingController();

  Stream<QuerySnapshot>? searchStream;
  bool isSearching = false;

  final CollectionReference ref = FirebaseFirestore.instance.collection('users');

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    messageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void startSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        isSearching = false;
        searchStream = null;
      });
      return;
    }

    setState(() {
      isSearching = true;
      searchStream = FirebaseFirestore.instance
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThan: query + 'z')
          .snapshots();
    });
  }

  @override
  Widget build(BuildContext context) {
    final stream = isSearching
        ? searchStream
        : FirebaseFirestore.instance.collection('users').snapshots();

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
        title: const Text('Fire Store'),
        actions: [
          IconButton(
            onPressed: () {
              auth.signOut().then((value) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              }).onError((error, stackTrace) {
                Utils.showSnackBar(
                  context,
                  'Error: ${error.toString()}',
                  backgroundColor: Colors.red,
                );
              });
            },
            icon: const Icon(Icons.logout_outlined),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: searchController,
                onChanged: startSearch,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9),
                  hintText: 'Search by name',
                  prefixIcon: const Icon(Icons.search, color: Colors.deepPurple),
                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.deepPurple),
                    onPressed: () {
                      searchController.clear();
                      startSearch('');
                    },
                  )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.deepPurple.shade200),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: stream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Colors.white));
                  }
                  if (snapshot.hasError) {
                    return const Center(child: Text('Some Error', style: TextStyle(color: Colors.white)));
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No records found.', style: TextStyle(color: Colors.white)));
                  }

                  return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      final doc = snapshot.data!.docs[index];
                      final data = doc.data() as Map<String, dynamic>;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          title: Text(
                            data['name'] ?? 'No Name',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.deepPurple,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 5),
                              Text('Age: ${data['age'] ?? 'N/A'}'),
                              Text('Message: ${data['message'] ?? 'N/A'}'),
                              Text('ID: ${data['id'] ?? 'N/A'}'),
                            ],
                          ),
                          trailing: PopupMenuButton(
                            icon: const Icon(Icons.more_vert, color: Colors.deepPurple),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'edit',
                                child: ListTile(
                                  leading: const Icon(Icons.edit, color: Colors.deepPurple),
                                  title: const Text('Edit'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    showMyDialog(data, doc.id);
                                  },
                                ),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: ListTile(
                                  leading: const Icon(Icons.delete_outline, color: Colors.red),
                                  title: const Text('Delete'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    ref.doc(doc.id).delete().then((value) {
                                      Utils.showSnackBar(
                                        context,
                                        'Deleted successfully',
                                        backgroundColor: Colors.green,
                                      );
                                    }).catchError((error) {
                                      Utils.showSnackBar(
                                        context,
                                        'Error: $error',
                                        backgroundColor: Colors.red,
                                      );
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddFirestoreData()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> showMyDialog(Map<String, dynamic> data, String docId) async {
    nameController.text = data['name'] ?? '';
    ageController.text = data['age']?.toString() ?? '';
    messageController.text = data['message'] ?? '';

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Update'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'Edit Name',
                    filled: true,
                    fillColor: Colors.deepPurple.shade100, // Purple background
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: ageController,
                  decoration: InputDecoration(
                    hintText: 'Edit Age',
                    filled: true,
                    fillColor: Colors.deepPurple.shade100, // Purple background
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: messageController,
                  decoration: InputDecoration(
                    hintText: 'Edit Message',
                    filled: true,
                    fillColor: Colors.deepPurple.shade100, // Purple background
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                FirebaseFirestore.instance
                    .collection('users')
                    .doc(docId)
                    .update({
                  'name': nameController.text,
                  'age': int.tryParse(ageController.text) ?? 0,
                  'message': messageController.text,
                }).then((value) {
                  Utils.showSnackBar(
                    context,
                    'Updated successfully',
                    backgroundColor: Colors.green,
                  );
                }).catchError((error) {
                  Utils.showSnackBar(
                    context,
                    'Error: $error',
                    backgroundColor: Colors.red,
                  );
                });
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
