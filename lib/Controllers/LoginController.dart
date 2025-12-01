import 'dart:convert';

import 'package:cfc_student_app/HomeScreen.dart';
import 'package:cfc_student_app/Models/Member.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/DbFunctions.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Logincontroller extends GetxController {
  final idTextField = TextEditingController().obs;
  final subsIdTextField = TextEditingController().obs;
  final passwordTextField = TextEditingController().obs;

  Future<void> pleaseLoginMember(bool refresh) async {
    try {
      if (idTextField.value.text.isNotEmpty &&
          passwordTextField.value.text.isNotEmpty) {
        String gymid = subsIdTextField.value.text;
        String id = idTextField.value.text;
        String pass = passwordTextField.value.text;
        final response = await http.get(
          Uri.parse(
              '${Commons.host}/Test/memberLogin.php?id=$id&gymId=$gymid&password=$pass'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
        ).timeout(const Duration(seconds: 7));

        Map<String, dynamic> jsonData = json.decode(response.body);
        Commons.hideProgressDialog();

        if (response.statusCode == 200) {
          // If the server did return a 200 CREATED response,
          // then parse the JSON.

          if (jsonData['message'] == "DATA MATCHED SUCCESSFULLY") {
            if (jsonData['student'] != null) {
              Member member = Member.fromJson(jsonData['student'], gymid);
              Dbfunctions.clearAllMembers();
              Dbfunctions.addMember(member);
              Commons.member = member;
            } else {
              Fluttertoast.showToast(
                msg: "Something went wrong",
                toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
                gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
                backgroundColor: Colors.black54,
                textColor: Colors.white,
                fontSize: 16.0,
              );
              return;
            }
            if (refresh) {
              Fluttertoast.showToast(
                msg: "Refresh Successfully",
                toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
                gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
                backgroundColor: Colors.black54,
                textColor: Colors.white,
                fontSize: 16.0,
              );
            } else {
              Fluttertoast.showToast(
                msg: "Logged in Successfully",
                toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
                gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
                backgroundColor: Colors.black54,
                textColor: Colors.white,
                fontSize: 16.0,
              );
            }
            Get.offAll(
              const HomeScreen(),
              transition: Transition.rightToLeft, // Left-to-right animation
              duration: const Duration(
                  milliseconds: 500), // Optional: animation duration
            );
          } else {
            Fluttertoast.showToast(
              msg: "Incorrect Id or Password",
              toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
              gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
              backgroundColor: Colors.black54,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          }
        } else if (response.statusCode == 404) {
          Fluttertoast.showToast(
            msg: "Incorrect Id or Password",
            toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
            gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
            backgroundColor: Colors.black54,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        } else {
          Fluttertoast.showToast(
            msg: "Something went wrong",
            toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
            gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
            backgroundColor: Colors.black54,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: "Please make sure the id and password is not empty.",
          toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
          gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> saveData(String id, String name, String joiningDate,
      String dueFee, String password, String comingFeeDate) async {
    if (name != null && joiningDate != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('id', id);
      await prefs.setString('username', name);
      await prefs.setString('joiningDate', joiningDate);
      await prefs.setString('due_fee', dueFee);
      await prefs.setString('password', password);
      await prefs.setString('comingFeeDate', comingFeeDate);
      await prefs.setBool('isLoggedIn', true);
    }
  }
}
