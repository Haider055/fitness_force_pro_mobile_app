import 'dart:async';
import 'package:cfc_student_app/HomeScreen.dart';
import 'package:cfc_student_app/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late SharedPreferences _prefs;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      _loadSavedValue();
    });
  }

  Future<void> _loadSavedValue() async {
    // Get.to(
    //   const PickAddressScreen(),
    //   transition: Transition.rightToLeft, // Left-to-right animation
    //   duration:
    //       const Duration(milliseconds: 500), // Optional: animation duration
    // );
    // return;

    bool isLogin = false;
    _prefs = await SharedPreferences.getInstance();
    isLogin = _prefs.getBool("isLoggedIn") ?? false;
    if (isLogin) {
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

    // Get.to(
    //   const PostedOrderDetailScreen(),
    //   transition: Transition.rightToLeft, // Left-to-right animation
    //   duration:
    //       const Duration(milliseconds: 500), // Optional: animation duration
    // );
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
        color: Colors.black,
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: SizedBox(
                      child: Image.asset(
                    "lib/assets/images/logo.png",
                    fit: BoxFit.contain,
                  )),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
