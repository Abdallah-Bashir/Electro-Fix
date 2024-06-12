// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/features/authentication/login/presentation_layer/screens/change_password.dart';
import 'package:flutter/material.dart';

class CheckUser extends StatefulWidget {
  const CheckUser({super.key});

  @override
  State<CheckUser> createState() => _CheckUserState();
}

class _CheckUserState extends State<CheckUser> {
  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  String userID = "";

  Future<void> getUserIDAndNavigate() async {
    if (formState.currentState!.validate()) {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection("Users").get();

      bool userFound = false;

      for (QueryDocumentSnapshot queryDocumentSnapshot in querySnapshot.docs) {
        if (queryDocumentSnapshot.get("email") == emailController.text) {
          userID = queryDocumentSnapshot.id;
          userFound = true;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ChangePassword(
                userID: userID,
              ),
            ),
          );
        }
      }

      if (userFound == false) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Incorrect Email'),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please Write Your Email'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Check Your Email",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 40, 15, 15),
          child: SingleChildScrollView(
            child: Form(
              key: formState,
              child: Column(
                children: [
                  AppTextFormField(
                    hintText: "Enter Your Email",
                    controller: emailController,
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  AppTextButton(
                    buttonText: "Next",
                    backgroundColor: Colors.teal,
                    onPressed: getUserIDAndNavigate,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
