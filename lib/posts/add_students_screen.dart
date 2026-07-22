import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:student_management_firestore/utils/utils.dart';
import 'package:student_management_firestore/widgets/round_button_widget.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class AddStudentsScreen extends StatefulWidget {
  const AddStudentsScreen({super.key});

  @override
  State<AddStudentsScreen> createState() => AddStudentsScreenState();
}

class AddStudentsScreenState extends State<AddStudentsScreen> {
  bool loading = false;

  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final semesterController = TextEditingController();
  final departmentController = TextEditingController();

  File? image;
  String? imageUrl;

  final fireStore = FirebaseFirestore.instance.collection('students');

  CollectionReference ref = FirebaseFirestore.instance.collection('students');

  Future getImageGellary() async {
    var pickFile = await ImagePicker().pickImage(source: ImageSource.gallery);

    setState(() {
      if (pickFile != null) {
        image = File(pickFile.path);
      }
    });
  }

  Future<String?> imageToBase64() async {
    if (image == null) return null;
    List<int> imagesConvert = await image!.readAsBytes();
    return base64Encode(imagesConvert);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneNumberController.dispose();
    addressController.dispose();
    emailController.dispose();
    semesterController.dispose();
    departmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Employee Details')),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue.shade200,
                    backgroundImage: image != null ? FileImage(image!) : null,
                    child: image == null
                        ? Icon(Icons.person, size: 50, color: Colors.white)
                        : null,
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        getImageGellary();
                      },
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.edit, color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Enter your name",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),

              SizedBox(height: 20),
              TextFormField(
                controller: phoneNumberController,
                decoration: InputDecoration(
                  hintText: "Enter your phone number",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Enter your email",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: semesterController,
                decoration: InputDecoration(
                  hintText: "Enter your semester",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: departmentController,
                decoration: InputDecoration(
                  hintText: "Enter your deparment",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: addressController,
                decoration: InputDecoration(
                  hintText: "Enter your address",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 20),

              RoundButtonWidget(
                text: 'Add',
                loading: loading,
                onTap: () async {
                  setState(() {
                    loading = true;
                  });
                  setState(() {
                    loading = true;
                  });
                  String id = DateTime.now().microsecondsSinceEpoch.toString();

                  String? image = await imageToBase64();
                  fireStore
                      .doc(id)
                      .set({
                        'id': id,
                        'nameController': nameController.text,
                        'phoneNumberController': phoneNumberController.text,
                        'addressController': addressController.text,
                        'emailController': emailController.text,
                        'semesterController': semesterController.text,
                        'departmentController': departmentController.text,
                        'image': image,
                      })
                      .then((value) {
                        setState(() {
                          loading = false;
                        });
                        Utils().toastMessage('Post Added Successfully');
                        Navigator.pop(context);
                      })
                      .onError((error, StackTrace) {
                        setState(() {
                          loading = false;
                        });
                        Utils().toastMessage(error.toString());
                        debugPrint(error.toString());
                      });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
