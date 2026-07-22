import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:student_management_firestore/posts/add_students_screen.dart';
import 'package:student_management_firestore/posts/edit_screen.dart';
import 'package:student_management_firestore/screens/login_screen.dart';
import 'package:student_management_firestore/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final auth = FirebaseAuth.instance;
  final editTextController = TextEditingController();
  final fireStore = FirebaseFirestore.instance
      .collection('students')
      .snapshots();

  CollectionReference ref = FirebaseFirestore.instance.collection('students');

  @override
  void dispose() {
    editTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Post', style: TextStyle(color: Colors.white)),
        automaticallyImplyLeading: false,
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
                  .onError((error, stacktree) {
                    Utils().toastMessage(error.toString());
                  });
            },
            icon: Icon(Icons.logout, color: Colors.white),
          ),
          SizedBox(width: 20),
        ],
      ),

      body: Column(
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: fireStore,
            builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              }

              if (snapshot.hasError) {
                return Text('Somting error');
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: EdgeInsets.all(12),
                      shadowColor: Colors.blue,
                      surfaceTintColor: Colors.cyan,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Colors.blue.shade200,
                                  backgroundImage:
                                      (snapshot.data!.docs[index].data() as Map)
                                              .containsKey('image') &&
                                          snapshot.data!.docs[index]['image'] !=
                                              null
                                      ? MemoryImage(
                                          base64Decode(
                                            snapshot.data!.docs[index]['image'],
                                          ),
                                        )
                                      : null,
                                  child:
                                      (snapshot.data!.docs[index].data() as Map)
                                              .containsKey('image') &&
                                          snapshot.data!.docs[index]['image'] !=
                                              null
                                      ? null
                                      : Icon(Icons.person, color: Colors.white),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  snapshot.data!.docs[index]['nameController']
                                      .toString(),
                                ),
                                Spacer(),
                                PopupMenuButton(
                                  color: Colors.white,
                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      value: 1,
                                      child: ListTile(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => EditScreen(
                                                id: snapshot
                                                    .data!
                                                    .docs[index]['id']
                                                    .toString(),
                                                image:
                                                    (snapshot.data!.docs[index]
                                                                .data()
                                                            as Map)
                                                        .containsKey('image')
                                                    ? snapshot
                                                          .data!
                                                          .docs[index]['image']
                                                    : null,
                                                nameController: snapshot
                                                    .data!
                                                    .docs[index]['nameController']
                                                    .toString(),
                                                phoneNumberController: snapshot
                                                    .data!
                                                    .docs[index]['phoneNumberController']
                                                    .toString(),
                                                addressController: snapshot
                                                    .data!
                                                    .docs[index]['addressController']
                                                    .toString(),
                                                emailController: snapshot
                                                    .data!
                                                    .docs[index]['emailController']
                                                    .toString(),
                                                semesterController: snapshot
                                                    .data!
                                                    .docs[index]['semesterController']
                                                    .toString(),
                                                departmentController: snapshot
                                                    .data!
                                                    .docs[index]['departmentController']
                                                    .toString(),
                                              ),
                                            ),
                                          );
                                        },
                                        leading: Icon(Icons.edit),

                                        title: Text('Edit'),
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 1,
                                      child: ListTile(
                                        onTap: () {
                                          ref
                                              .doc(
                                                snapshot.data!.docs[index]['id']
                                                    .toString(),
                                              )
                                              .delete();
                                        },
                                        leading: Icon(Icons.delete),

                                        title: Text('Delete'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Divider(color: Colors.black),
                            Row(
                              children: [
                                Icon(Icons.phone),
                                SizedBox(width: 12),
                                Text(
                                  snapshot
                                      .data!
                                      .docs[index]['phoneNumberController']
                                      .toString(),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(Icons.location_on),
                                SizedBox(width: 12),
                                Text(
                                  snapshot
                                      .data!
                                      .docs[index]['addressController']
                                      .toString(),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(Icons.mail),
                                SizedBox(width: 12),
                                Text(
                                  snapshot.data!.docs[index]['emailController']
                                      .toString(),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(Icons.school),
                                SizedBox(width: 12),
                                Text(
                                  snapshot
                                      .data!
                                      .docs[index]['semesterController']
                                      .toString(),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.apartment),
                                SizedBox(width: 12),
                                Text(
                                  snapshot
                                      .data!
                                      .docs[index]['departmentController']
                                      .toString(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddStudentsScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
