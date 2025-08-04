import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handyman_technician_app/modules/auth/controller/authController.dart';
import '../../../Widget/auth_header.dart';
import '../../../theme/colors.dart';
import '../../../widget/defaultTextInput.dart';
import '../../../widget/passwordInput.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final authController = Get.put(AuthenticationController());
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(
              title: 'Login to your account',
              subtitle: 'Welcome back!',
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DefaultTextInput(
                      hint: "Enter Email ID",
                      label: "Email ID",
                      onChange: authController.onUsernameChanged,
                    ),
                    const SizedBox(height: 20),
                    PasswordInput(
                      hint: "Enter Password",
                      label: "Password",
                      onChange: authController.onPasswordChanged,
                    ),
                    /*  Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // TODO: Add forgot password route
                        },
                        child: const Text(
                          'Forgot Password',
                          style: TextStyle(
                            color: AppColor.maincolor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ), */
                    const SizedBox(height: 20),
                    InkWell(
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      onTap: () {
                        print(
                          "88888888888888 submit login ${_formKey.currentState!.validate()}",
                        );
                        // if (_formKey.currentState!.validate()) {
                        authController.submitLogin();
                        // }
                      },
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColor.maincolor,
                        ),
                        child: const Center(
                          child: Text(
                            'LOGIN',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'PoppinsMedium',
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text.rich(
                        TextSpan(
                          text: "Doesn't have an account? ",
                          style: const TextStyle(color: Colors.black54),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () {
                                  // TODO: Replace with actual route
                                  Get.toNamed('/signup');
                                },
                                child: const Text(
                                  'Signup',
                                  style: TextStyle(
                                    color: AppColor.signupTextColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
