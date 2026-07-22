import 'package:student_management_firestore/screens/login_screen.dart';
import 'package:student_management_firestore/utils/utils.dart';
import 'package:student_management_firestore/widgets/round_button_widget.dart';
import 'package:student_management_firestore/widgets/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ForgotPassScreen extends StatefulWidget {
  const ForgotPassScreen({super.key});

  @override
  State<ForgotPassScreen> createState() => ForgotPassScreenState();
}

class ForgotPassScreenState extends State<ForgotPassScreen> {
  final emailController = TextEditingController();
  final auth = FirebaseAuth.instance;
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Forgot Password',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Column(
            children: [
              Text(
                'Enter a email to get reset password link',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 20),
              TextFormFieldWidget(
                controller: emailController,
                hintText: 'Enter your email',
              ),
              SizedBox(height: 30),

              RoundButtonWidget(
                onTap: () {
                  auth.sendPasswordResetEmail(email: emailController.text);

                  try {
                    setState(() {
                      loading = true;
                    });
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  } catch (e) {
                    setState(() {
                      loading = false;
                    });
                    Utils().toastMessage(e.toString());
                  }
                },
                text: 'Send link',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
