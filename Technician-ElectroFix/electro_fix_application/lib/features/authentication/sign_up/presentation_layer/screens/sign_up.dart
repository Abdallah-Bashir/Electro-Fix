import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/terms_and_conditions.dart';
import 'package:electro_fix_application/features/authentication/sign_up/presentation_layer/screens/fill_profile.dart';
import 'package:electro_fix_application/features/authentication/sign_up/presentation_layer/widgets/already_have_an_account.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final formkey = GlobalKey<FormState>();
  bool isobscureText = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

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
                "Create Account",
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: Color(0xFF00367E),
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              const Text(
                "Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
                textAlign: TextAlign.start,
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.normal),
              ),
              const SizedBox(
                height: 25,
              ),
              Form(
                  key: formkey,
                  child: Column(
                    children: [
                      AppTextFormField(
                        controller: emailController,
                        hintText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      AppTextFormField(
                        controller: passwordController,
                        prefixIcon: const Icon(Icons.lock_outline),
                        hintText: "Password",
                        isobscureText: isobscureText,
                        suffixIcon: GestureDetector(
                            onTap: () {
                              setState(() {
                                isobscureText = !isobscureText;
                              });
                            },
                            child: Icon(isobscureText
                                ? Icons.visibility_off
                                : Icons.visibility)),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      AppTextFormField(
                          controller: phoneNumberController,
                          prefixIcon: const Icon(Icons.phone_android_outlined),
                          hintText: "Phone number")
                    ],
                  )),
              const SizedBox(
                height: 25,
              ),
              AppTextButton(
                  buttonText: "Create Account",
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const FillProfile()));
                  }),
              const SizedBox(
                height: 30,
              ),
              const Row(children: [
                Expanded(
                  child: Divider(
                    color: Color(0xFFE0E0E0),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'Or Sign Up With',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color(0xff9E9E9E),
                    ),
                  ),
                ),
                Expanded(
                    child: Divider(
                  color: Color(0xffE0E0E0),
                ))
              ]),
              const SizedBox(
                height: 20,
              ),
              AppTextButton(
                buttonText: "Sign Up With Google",
                onPressed: () {},
                backgroundColor: Colors.red[700],
                verticalPadding: 6,
                buttonHeight: 40,
                borderRadius: 50,
              ),
              const SizedBox(
                height: 15,
              ),
              AppTextButton(
                buttonText: "Sign Up With Facebook",
                onPressed: () {},
                backgroundColor: Colors.lightBlue[800],
                verticalPadding: 6,
                buttonHeight: 40,
                borderRadius: 50,
              ),
              const SizedBox(
                height: 25,
              ),
              const TermsAndConditionsText(),
              const SizedBox(
                height: 25,
              ),
              const Center(child: AlreadyHaveAnAccount())
            ],
          ),
        ),
      )),
    );
  }
}
