import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/bio_text_field.dart';
import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, this.technicianID});
  final String? technicianID;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController identityController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  String? selectedValue;

  final List<String> appliances = [
    'TVs',
    "Refrigerator",
    "Washing Machines",
    'Air Conditioner',
    "Other Appliances"
  ];

  Future<void> updateMyInfo() async {
    if (formState.currentState!.validate()) {
      await FirebaseFirestore.instance
          .collection("Technicians")
          .doc(widget.technicianID)
          .update({
        "bio": bioController.text,
        "email": emailController.text,
        "identityNumber": identityController.text,
        "location": locationController.text,
        "phoneNumber": phoneNumberController.text,
        "specialization": selectedValue,
        "username": usernameController.text,
      });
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
                    controller: emailController,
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
                    height: 15,
                  ),
                  AppTextFormField(
                    controller: phoneNumberController,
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
                    height: 15,
                  ),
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
                    height: 15,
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
                    height: 15,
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
                    height: 15,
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
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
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
                    height: 15,
                  ),
                  BioTextField(
                    bioController: bioController,
                  ),
                  const SizedBox(
                    height: 45,
                  ),
                  AppTextButton(
                    buttonText: "Submit",
                    onPressed: updateMyInfo,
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
