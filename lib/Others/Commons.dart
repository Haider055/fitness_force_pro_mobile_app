import 'package:cfc_student_app/Models/Member.dart';
import 'package:cfc_student_app/Others/CupertinoProgressDialog.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Commons {
  static String host = "https://fitnessforcepro.com";
  static late Member member;

  static getCurrentDate() {
    String date = "";
    try {
      DateTime dateToday = DateTime.now();
      date = dateToday.toString().substring(0, 10);
      DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(date);
      date = DateFormat("dd MMMM, yyyy").format(parsedDate);
      date ??= "";
    } catch (e) {
      e.toString();
    }
    return date;
  }

  static String getCurrentTime() {
    String time = "";
    try {
      final now = DateTime.now();
      time = DateFormat('HH:mm:ss').format(now);
    } catch (e) {
      e.toString();
    }
    return time;
  }

  static String getCurrentTimeHumanRead() {
    String time = "";
    try {
      final now = DateTime.now();
      time = DateFormat('h:mm a').format(now);
    } catch (e) {
      e.toString();
    }
    return time;
  }

  static void showProgressDialog(BuildContext context) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: const CupertinoProgressDialog(msg: 'Please Wait'),
      ),
      barrierDismissible: false,
    );
  }

  static void hideProgressDialog() {
    if (Get.isDialogOpen!) {
      Get.back();
    }
  }
}
