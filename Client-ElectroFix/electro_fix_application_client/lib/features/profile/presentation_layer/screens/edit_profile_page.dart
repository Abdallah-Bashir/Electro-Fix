import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/upload_button.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, this.userID});
  final String? userID;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  TextEditingController email = TextEditingController();
  TextEditingController phonenumber = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController username = TextEditingController();
  final GlobalKey<FormState> formState = GlobalKey<FormState>();

  XFile? profileImage;
  String? profilePictureUrl;

  Future<void> updateOurProfile() async {
    if (formState.currentState!.validate()) {
      FirebaseFirestore.instance.collection("Users").doc(widget.userID).update({
        "email": email.text,
        "location": location.text,
        "phoneNumber": phonenumber.text,
        "username": username.text
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill out all the fields with valid values.'),
        ),
      );
    }
  }

  Future<void> pickProfilePicture() async {
    ImagePicker imagePicker = ImagePicker();
    profileImage = await imagePicker.pickImage(source: ImageSource.camera);

    if (profileImage != null) {
      File profileFile = File(profileImage!.path);

      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference reference =
          FirebaseStorage.instance.ref().child('ProfilePictures/$fileName');
      UploadTask uploadTask = reference.putFile(profileFile);
      TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
      profilePictureUrl = await taskSnapshot.ref.getDownloadURL();
    } else {
      // Handle case where profileImage is null
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a profile picture.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: formState,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AppTextFormField(
                    hintText: "username",
                    controller: username,
                    prefixIcon: const Icon(Icons.person),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a valid username";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  AppTextFormField(
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    hintText: "Email",
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a valid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  AppTextFormField(
                    controller: phonenumber,
                    keyboardType: TextInputType.phone,
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter a valid phone number";
                      }
                      return null;
                    },
                    prefixIcon: const Icon(Icons.phone_android_outlined),
                    hintText: "Phone number",
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  AppTextFormField(
                    hintText: "Location",
                    controller: location,
                    prefixIcon: const Icon(Icons.location_on),
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a valid location";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  UploadButton(
                      onPressed: pickProfilePicture,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text(
                        "Change Your Profile",
                        style: TextStyle(color: Colors.black),
                      )),
                  const SizedBox(
                    height: 20,
                  ),
                  AppTextButton(
                    buttonText: "Submit",
                    backgroundColor: Colors.teal,
                    onPressed: updateOurProfile,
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
