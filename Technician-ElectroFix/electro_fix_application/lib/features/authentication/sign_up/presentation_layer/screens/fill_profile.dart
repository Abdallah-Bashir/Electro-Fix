// ignore_for_file: avoid_print, use_build_context_synchronously

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/bio_text_field.dart';
import 'package:electro_fix_application/core/widgets/upload_button.dart';
import 'package:electro_fix_application/features/authentication/login/presentation_layer/screens/login.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FillProfile extends StatefulWidget {
  const FillProfile({super.key, required this.technicianID});

  final String technicianID;

  @override
  State<FillProfile> createState() => _FillProfileState();
}

class _FillProfileState extends State<FillProfile> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController identityController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  String? selectedValue;

  XFile? profileImage;
  XFile? identityImage;

  String? profilePictureUrl;
  String? identityPictureUrl;

  final List<String> appliances = [
    'TVs',
    "Refrigerator",
    "Washing Machines",
    'Air Conditioner',
    "Other Appliances"
  ];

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
    }
  }

  Future<void> pickIdentityCard() async {
    ImagePicker imagePicker = ImagePicker();
    identityImage = await imagePicker.pickImage(source: ImageSource.camera);

    if (identityImage != null) {
      File identityFile = File(identityImage!.path);

      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference reference =
          FirebaseStorage.instance.ref().child('IdentityPictures/$fileName');
      UploadTask uploadTask = reference.putFile(identityFile);
      TaskSnapshot taskSnapshot = await uploadTask.whenComplete(() => null);
      identityPictureUrl = await taskSnapshot.ref.getDownloadURL();
    }
  }

  Future<void> completeProfile() async {
    if (formState.currentState!.validate()) {
      await FirebaseFirestore.instance
          .collection('Technicians')
          .doc(widget.technicianID)
          .update({
        'username': usernameController.text,
        'specialization': selectedValue,
        'location': locationController.text,
        'identityNumber': identityController.text,
        "bio": bioController.text,
        "mySavedPosts": [],
        "myRequestedPosts": [],
        "profilePictureUrl": profilePictureUrl,
        "identityPictureUrl": identityPictureUrl
      });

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
          content: Text('Please fill out all the fields with valid values.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        child: Form(
          key: formState,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Fill Your Profile",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: Color(0xFF00367E),
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text(
                  "At our app, we take the security of your information seriously.",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.normal),
                ),
                const SizedBox(
                  height: 50,
                ),
                Column(
                  children: [
                    AppTextFormField(
                      hintText: "username",
                      controller: usernameController,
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
                      hintText: "Location",
                      controller: locationController,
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
                    AppTextFormField(
                      hintText: "Identification Number",
                      controller: identityController,
                      prefixIcon: const Icon(Icons.confirmation_number),
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a valid identity number";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    DropdownButtonFormField2<String>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: ColorManager.backgroundcolorofformfield,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.0),
                            borderSide: const BorderSide(
                                width: 1.3, color: ColorManager.mainBlue)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16.0),
                            borderSide: const BorderSide(
                                width: 1.3, color: Color(0xffEDEDED))),
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        // Add more decoration..
                      ),
                      hint: const Text(
                        'Select Your Specialization',
                        style: TextStyle(fontSize: 14),
                      ),
                      items: appliances
                          .map((item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ))
                          .toList(),
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return "Please choose your specialization";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        selectedValue = value;
                      },
                      buttonStyleData: const ButtonStyleData(
                          padding: EdgeInsets.only(right: 8),
                          overlayColor: WidgetStatePropertyAll(Colors.white)),
                      iconStyleData: const IconStyleData(
                        icon: Icon(
                          Icons.arrow_drop_down,
                          color: Colors.black,
                        ),
                        iconSize: 24,
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.white),
                      ),
                      menuItemStyleData: const MenuItemStyleData(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          overlayColor: WidgetStatePropertyAll(Colors.white)),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    BioTextField(
                      bioController: bioController,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    UploadButton(
                      onPressed: pickProfilePicture,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text(
                        "Upload Your Picture",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    UploadButton(
                      onPressed: pickIdentityCard,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text(
                        "Upload Your Identity card",
                        style: TextStyle(color: Colors.black),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 40,
                ),
                AppTextButton(
                  buttonText: "Finish",
                  onPressed: completeProfile,
                )
              ],
            ),
          ),
        ),
      )),
    );
  }
}
