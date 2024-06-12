// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/create_post_button.dart';
import 'package:electro_fix_application/core/widgets/dropdown_button.dart';
import 'package:flutter/material.dart';

class CreatePost extends StatefulWidget {
  const CreatePost({super.key, this.userID});

  final String? userID;

  @override
  State<CreatePost> createState() => _CreatePostState();
}

class _CreatePostState extends State<CreatePost> {
  TextEditingController description = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController address = TextEditingController();
  String? selectedDeviceType = "";
  final formkey = GlobalKey<FormState>();

  final List<String> choices = [
    'TVs',
    "Refrigerator",
    "Washing Machines",
    'Air Conditioner',
    "Other Appliances"
  ];

  Future<void> createPost() async {
    if (formkey.currentState!.validate()) {
      final documentReference =
          await FirebaseFirestore.instance.collection("UserPosts").add({
        "deviceType": selectedDeviceType,
        "description": description.text,
        "location": location.text,
        "address": address.text,
        "timeStamp": DateTime.now(),
        "userID": widget.userID
      });

      await FirebaseFirestore.instance
          .collection("Users")
          .doc(widget.userID)
          .update({
        "myPosts": FieldValue.arrayUnion([documentReference.id])
      });

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill out all the fields with valid values.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: const Text("Create Post"),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
          child: ListView(
            children: [
              Form(
                key: formkey,
                child: Column(
                  children: [
                    DropDownButton(
                      choices: choices,
                      onSelectionChanged: (newValue) {
                        setState(() {
                          selectedDeviceType = newValue;
                        });
                      },
                    ),
                    AppTextFormField(
                      hintText: "Description",
                      controller: description,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter a description';
                        }
                        return null;
                      },
                      maxLines: 5,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AppTextFormField(
                      hintText: "Location",
                      controller: location,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter a location';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    AppTextFormField(
                      hintText: "Address",
                      controller: address,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter an address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CreatePostButton(
                      onPressed: createPost,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
