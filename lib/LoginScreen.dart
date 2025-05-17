import 'dart:io';

import 'package:cfc_student_app/CommonTextField.dart';
import 'package:cfc_student_app/Controllers/LoginController.dart';
import 'package:cfc_student_app/FullWidthButton.dart';
import 'package:cfc_student_app/HeadingText.dart';
import 'package:cfc_student_app/Headingdescription.dart';
import 'package:cfc_student_app/HomeScreen.dart';
import 'package:cfc_student_app/ScanQRAttendance.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final Logincontroller controller = Get.put(Logincontroller());
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        exit(0);
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("lib/assets/images/logo.png",
                    fit: BoxFit.contain, height: 180, width: 180),
                const Padding(
                  padding: EdgeInsets.only(left: 24.0, top: 12.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: HeadingText(
                        text: "Please Login", size: 29.0, centerAlign: false),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 34.0, top: 4.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Headingdescription(
                        size: 14.0,
                        centerAlign: false,
                        text: "Ask GYM admin for your id and password."),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      top: 40.0, left: 8.0, right: 8.0, bottom: 12.0),
                  child: CommonTextField(
                      hint: "ID",
                      controller: controller.idTextField(),
                      needprefixIcon: true,
                      prefixIcon: const Icon(Icons.lock),
                      needPasswordSuffixIcon: false),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CommonTextField(
                      hint: "Password",
                      controller: controller.passwordTextField(),
                      needprefixIcon: true,
                      prefixIcon: const Icon(Icons.person_2_outlined),
                      needPasswordSuffixIcon: true),
                ),
                Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: FullWidthButton(
                      text: "Login",
                      color: MyColors.themeYellowColor,
                      onPressed: () async {
                        // Get.to(const HomeScreen());
                        // Get.to(const ScanQRAttendance());
                        setState(() {
                          isLoading = true;
                        });
                        await controller.pleaseLoginMember();
                        setState(() {
                          isLoading = false;
                        });
                      }),
                ),
                isLoading
                    ? SizedBox(
                        height: 60,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                      )
                    : const SizedBox(
                        height: 60,
                      )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
