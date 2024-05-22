import 'package:electro_fix_application/core/functions/validate_email.dart';
import 'package:electro_fix_application/core/functions/validate_password.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/features/authentication/login/presentation_layer/widgets/do_you_want_to_register.dart';
import 'package:electro_fix_application/core/widgets/terms_and_conditions.dart';
import 'package:electro_fix_application/navigation_bar_menu.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formkey = GlobalKey<FormState>();
  bool isobscureText = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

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
                "Welcome back",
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
                "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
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
                        validator: validateEmail,
                        controller: emailController,
                        hintText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      AppTextFormField(
                        validator: validatePassword,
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
                      )
                    ],
                  )),
              const SizedBox(
                height: 24,
              ),
              const Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  "Forget Password?",
                  style: TextStyle(
                      color: Color(0xFF00367E),
                      fontSize: 13,
                      fontWeight: FontWeight.w400),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              AppTextButton(
                buttonText: "Login",
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const NavigationBarMenu()));
                  }
                },
              ),
              const SizedBox(
                height: 40,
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
                    'Or Sign In With',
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
                height: 30,
              ),
              AppTextButton(
                buttonText: "Sign In With Google",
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
                buttonText: "Sign In With Facebook",
                onPressed: () {},
                backgroundColor: Colors.lightBlue[800],
                verticalPadding: 6,
                buttonHeight: 40,
                borderRadius: 50,
              ),
              const SizedBox(
                height: 30,
              ),
              const TermsAndConditionsText(),
              const SizedBox(
                height: 40,
              ),
              const Center(child: DoYouWantToRegister())
            ],
          ),
        ),
      )),
    );
  }
}
