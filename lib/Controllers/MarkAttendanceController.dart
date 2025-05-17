import 'dart:convert';

import 'package:cfc_student_app/Models/FeeRecord.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class MarkAttendanceController extends GetxController {
  Future<String> pleaseMarkAttendance(String id, String url) async {
    // https://grey-spoonbill-449720.hostingersite.com/Apis/markStudentAttendance.php

    List<FeeRecord> list = [];
    DateTime now = DateTime.now();
    String month = DateFormat.MMMM().format(now);
    String year = now.year.toString();
    String date = getCurrentDate();

    try {
      final response = await http.get(
        Uri.parse('$url?id=$id&month=$month&year=$year&date=$date'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] != null) {
          if (jsonData['message'] == "Attendance Marked Successfully") {
            return "Success";
          } else if (jsonData['message'] == "Attendance Already Marked") {
            return "Already";
          } else {
            return "";
          }
        }
        return "";
      } else if (response.statusCode == 404) {
        // Fluttertoast.showToast(
        //   msg: "Records Not Found",
        //   toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
        //   gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
        //   backgroundColor: Colors.black54,
        //   textColor: Colors.white,
        //   fontSize: 16.0,
        // );

        return "Member not found";
      } else {
        // Fluttertoast.showToast(
        //   msg: "Something went wrong",
        //   toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
        //   gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
        //   backgroundColor: Colors.black54,
        //   textColor: Colors.white,
        //   fontSize: 16.0,
        // );

        return "Something went wrong";
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  static getCurrentDate() {
    String date = "";
    try {
      DateTime dateToday = DateTime.now();
      date = dateToday.toString().substring(0, 10);
      DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(date);
      date = DateFormat("dd-MM-yyyy").format(parsedDate);
      date ??= "";
    } catch (e) {
      e.toString();
    }
    return date;
  }
}
