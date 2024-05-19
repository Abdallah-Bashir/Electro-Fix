import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/features/home/presenatation_layer/screens/home_page.dart';
import 'package:flutter/material.dart';

class FillProfile extends StatefulWidget {
  const FillProfile({super.key});

  @override
  State<FillProfile> createState() => _FillProfileState();
}

class _FillProfileState extends State<FillProfile> {
  final formkey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final specializationController = TextEditingController();
  final locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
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
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFF00367E),
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              Form(
                key: formkey,
                child: Column(
                  children: [
                    AppTextFormField(
                      hintText: "username",
                      controller: usernameController,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    AppTextFormField(
                      hintText: "Specialization",
                      controller: specializationController,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    AppTextFormField(
                      hintText: "Location",
                      controller: locationController,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              AppTextButton(
                  buttonText: "Finish",
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomePage()));
                  })
            ],
          ),
        ),
      )),
    );
  }
}
