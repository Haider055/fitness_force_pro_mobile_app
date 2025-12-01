import 'dart:async';
import 'package:cfc_student_app/HomeScreen.dart';
import 'package:cfc_student_app/LoginScreen.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/DbFunctions.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      _loadSavedValue();
    });
  }

  Future<void> _loadSavedValue() async {
    if (Dbfunctions.getAllMembers().isNotEmpty) {
      Commons.member = Dbfunctions.getAllMembers().first;
      Get.to(
        const HomeScreen(),
        transition: Transition.rightToLeft, // Left-to-right animation
        duration:
            const Duration(milliseconds: 500), // Optional: animation duration
      );
    } else {
      Get.to(
        const LoginScreen(),
        transition: Transition.rightToLeft, // Left-to-right animation
        duration:
            const Duration(milliseconds: 500), // Optional: animation duration
      );
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: SizedBox(
                      height: 150,
                      width: MediaQuery.of(context).size.width / 1.5,
                      child: SvgPicture.asset(
                        "lib/assets/icons/main_icon_mobile_vi.svg",
                        fit: BoxFit.contain,
                      )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
