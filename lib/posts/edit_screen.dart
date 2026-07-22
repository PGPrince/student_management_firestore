import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:student_management_firestore/utils/utils.dart';
import 'package:student_management_firestore/widgets/round_button_widget.dart';
import 'package:flutter/material.dart';

class EditScreen extends StatefulWidget {
  final String id;
  final String nameController;
  final String phoneNumberController;
  final String addressController;
  final String emailController;
  final String semesterController;
  final String departmentController;
  final String? image; // existing Base64 image string from Firestore

  const EditScreen({
    super.key,
    required this.id,
    required this.nameController,
    required this.phoneNumberController,
    required this.addressController,
    required this.emailController,
    required this.semesterController,
    required this.departmentController,
    required this.image,
  });

  @override
  State<EditScreen> createState() => EditScreenState();
}

class EditScreenState extends State<EditScreen> {
  bool loading = false;

  File? image; // newly picked image (if user changes the photo)
  String? existingBase64; // old image, already saved in Firestore

  final nameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final semesterController = TextEditingController();
  final departmentController = TextEditingController();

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
    if (image == null) {
      return existingBase64;
    }
    List<int> imagesConvert = await image!.readAsBytes();
    return base64Encode(imagesConvert);
  }

  @override
  void initState() {
    super.initState();

    // Fill text fields with existing data
    nameController.text = widget.nameController;
    phoneNumberController.text = widget.phoneNumberController;
    addressController.text = widget.addressController;
    emailController.text = widget.emailController;
    semesterController.text = widget.semesterController;
    departmentController.text = widget.departmentController;

    // Load existing image (important - this was missing before)
    existingBase64 = widget.image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Employee Details')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile picture + edit icon
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue.shade200,
                    backgroundImage: image != null
                        ? FileImage(image!) as ImageProvider
                        : (existingBase64 != null
                              ? MemoryImage(base64Decode(existingBase64!))
                              : null),
                    child: (image == null && existingBase64 == null)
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
                text: 'Update',
                loading: loading,
                onTap: () async {
                  setState(() {
                    loading = true;
                  });

                  String? image = await imageToBase64();

                  ref
                      .doc(widget.id)
                      .update({
                        'nameController': nameController.text,
                        'phoneNumberController': phoneNumberController.text,
                        'emailController': emailController.text,
                        'semesterController': semesterController.text,
                        'departmentController': departmentController.text,
                        'addressController': addressController.text,
                        'image': image,
                      })
                      .then((value) {
                        setState(() {
                          loading = false;
                        });
                        Navigator.pop(context);
                        Utils().toastMessage('Update Succefully');
                      })
                      .onError((error, stackTrace) {
                        setState(() {
                          loading = false;
                        });
                        Utils().toastMessage(error.toString());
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
