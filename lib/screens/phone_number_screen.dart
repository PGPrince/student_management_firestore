import 'package:student_management_firestore/screens/otp_screen.dart';
import 'package:student_management_firestore/utils/utils.dart';
import 'package:student_management_firestore/widgets/round_button_widget.dart';
import 'package:student_management_firestore/widgets/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => PhoneNumberScreenState();
}

class PhoneNumberScreenState extends State<PhoneNumberScreen> {
  final auth = FirebaseAuth.instance;
  final phoneNumberController = TextEditingController();

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Phone Number'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Column(
            children: [
              TextFormFieldWidget(
                controller: phoneNumberController,
                hintText: '+880 1111221111',
              ),
              SizedBox(height: 30),

              RoundButtonWidget(
                loading: loading,
                onTap: () {
                  auth.verifyPhoneNumber(
                    phoneNumber: phoneNumberController.text,
                    verificationCompleted: (_) {},
                    verificationFailed: (e) {
                      Utils().toastMessage(e.toString());
                    },

                    codeSent: (String verificatiionId, int? token) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              OtpScreen(verificatiionId: verificatiionId),
                        ),
                      );
                    },
                    codeAutoRetrievalTimeout: (e) {},
                  );
                },
                text: 'Send OTP',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
