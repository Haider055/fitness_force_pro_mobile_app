import 'dart:io';

import 'package:cfc_student_app/Others/CommonTextField.dart';
import 'package:cfc_student_app/Controllers/LoginController.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/FullWidthButton.dart';
import 'package:cfc_student_app/Others/HeadingText.dart';
import 'package:cfc_student_app/Others/Headingdescription.dart';
import 'package:cfc_student_app/HomeScreen.dart';
import 'package:cfc_student_app/ScanQRAttendance.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final Logincontroller controller = Get.put(Logincontroller());
  bool isLoading = false;
  bool _isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        exit(0);
      },
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  // App Logo
                  Center(
                    child: SvgPicture.asset(
                      "lib/assets/icons/main_icon_mobile_vi.svg",
                      fit: BoxFit.contain,
                      height: 37,
                      width: MediaQuery.of(context).size.width / 2,
                    ),
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    "Sign in to your\nAccount",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins",
                      fontSize: 22,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Please enter your details to sign in to\nyour account.",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                      fontFamily: "Poppins",
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Username
                  const Text(
                    "Gym ID",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: "Poppins",
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.subsIdTextField(),
                    decoration: InputDecoration(
                      hintText: "Gym ID",
                      hintStyle: const TextStyle(color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Member ID",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: "Poppins",
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.idTextField(),
                    decoration: InputDecoration(
                      hintText: "Member ID",
                      hintStyle: const TextStyle(color: Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Password
                  const Text(
                    "Password",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      fontFamily: "Poppins",
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.passwordTextField(),
                    obscureText: _isPasswordHidden,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordHidden =
                                !_isPasswordHidden; // 👈 toggle visibility
                          });
                        },
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      hintText: "Password",
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB833E1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      onPressed: () {
                        if (controller.subsIdTextField.value.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Gym ID is empty");
                          return;
                        }
                        if (controller.idTextField.value.text.isEmpty) {
                          Fluttertoast.showToast(msg: "ID is empty");
                          return;
                        }
                        if (controller.passwordTextField.value.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Password is empty");
                          return;
                        }
                        Commons.showProgressDialog(context);
                        controller.pleaseLoginMember(false);
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          fontFamily: "Poppins",
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
