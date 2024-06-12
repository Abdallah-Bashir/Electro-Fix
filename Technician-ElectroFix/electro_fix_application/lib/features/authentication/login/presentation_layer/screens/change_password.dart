// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/features/authentication/login/presentation_layer/screens/login.dart';
import 'package:flutter/material.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key, required this.technicianID});

  final String technicianID;

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  Future<void> changePasswordAndNavigate() async {
    if (formState.currentState!.validate()) {
      if (widget.technicianID.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection("Technicians")
            .doc(widget.technicianID)
            .update({"password": passwordController.text});

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(
              technicianID: widget.technicianID,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Your Information not found"),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your new password"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Change Your Password",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 40, 15, 15),
          child: SingleChildScrollView(
            child: Form(
              key: formState,
              child: Column(
                children: [
                  AppTextFormField(
                    hintText: "Type New Password",
                    controller: passwordController,
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  AppTextButton(
                      buttonText: "Submit",
                      onPressed: changePasswordAndNavigate)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
