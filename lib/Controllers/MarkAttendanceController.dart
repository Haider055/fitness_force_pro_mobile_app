import 'dart:convert';

import 'package:cfc_student_app/LoginScreen.dart';
import 'package:cfc_student_app/Models/Attendance.dart';
import 'package:cfc_student_app/Models/FeeRecord.dart';
import 'package:cfc_student_app/Others/MyButton.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class MarkAttendanceController extends GetxController {
  Future<String> pleaseMarkAttendance(
      String id, String url, String comingFeeDate) async {
    DateTime now = DateTime.now();
    String month = "October";
    String year = now.year.toString();
    String date = Commons.getCurrentDate();
    String time = Commons.getCurrentTime();
    String timeHuman = Commons.getCurrentTimeHumanRead();
    String gymId = Commons.member.gymId;
    comingFeeDate = convertDateToReadable(comingFeeDate);

    try {
      final response = await http.get(
        Uri.parse(
            '$url?id=$id&gymId=$gymId&month=$month&year=$year&date=$date&time=$time&comingFeeDate=1 November, 2025'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);
      print(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] != null) {
          if (jsonData['message'] == "Your Fee is not PAID") {
            Get.back();
            Get.defaultDialog(
              backgroundColor: Colors.red,
              titleStyle: const TextStyle(
                  fontSize: 20.0,
                  color: Colors.white,
                  fontWeight: FontWeight.w600),
              titlePadding: EdgeInsets.only(top: 16, left: 8.0, right: 8.0),
              title: "Fee Not Paid",
              middleText: "",
              content: Column(
                children: <Widget>[
                  Text(
                    "Your Fee is Not Paid,",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 17.0,
                        fontFamily: 'Poppins'),
                  ),
                  Text("Last date was $comingFeeDate. Date has Over.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 17.0,
                      )),
                  Text("Please contact Admin.",
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 17.0,
                      )),
                ],
              ),
              textConfirm: "",
              confirm: MyButton(
                  text: "OK",
                  textColor: MyColors.blackColor,
                  color: MyColors.whiteColor,
                  onPressed: () async {
                    Get.back();
                  }),
              confirmTextColor: Colors.white,
            );
          } else if (jsonData['message'] == "Attendance Marked Successfully") {
            Fluttertoast.showToast(msg: jsonData['message']);
            Get.back();
            Get.defaultDialog(
              backgroundColor: Colors.white,
              titleStyle: const TextStyle(
                  fontSize: 20.0,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
              titlePadding: EdgeInsets.only(top: 16, left: 8.0, right: 8.0),
              title: "Attendance Marked \n Successfully",
              middleText: "",
              content: Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Image.asset("lib/assets/icons/checkicon.png",
                        height: 36, width: 36),
                  ),
                  Text(
                    "Your QR code has been scanned successfully.Your attendance has been marked.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 17.0,
                        fontFamily: 'Poppins'),
                  ),
                ],
              ),
              textConfirm: "",
              confirm: MyButton(
                  text: "OK",
                  textColor: MyColors.whiteColor,
                  color: MyColors.themeColor,
                  onPressed: () async {
                    Get.back();
                  }),
              confirmTextColor: Colors.white,
            );
            return "Success";
          } else if (jsonData['message'] == "Attendance Already Marked") {
            Fluttertoast.showToast(msg: jsonData['message']);
            Get.back();
            Get.defaultDialog(
              backgroundColor: const Color.fromARGB(255, 248, 213, 86),
              titleStyle: const TextStyle(
                  fontSize: 20.0,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
              titlePadding: EdgeInsets.only(top: 16, left: 8.0, right: 8.0),
              title: "Attendance Already Marked",
              middleText: "",
              content: Column(
                children: <Widget>[
                  Text(
                    "This QR code has already been scanned. Your attendance is already marked.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 17.0,
                        fontFamily: 'Poppins'),
                  ),
                ],
              ),
              textConfirm: "",
              confirm: MyButton(
                  text: "OK",
                  textColor: MyColors.whiteColor,
                  color: MyColors.themeColor,
                  onPressed: () async {
                    Get.back();
                  }),
              confirmTextColor: Colors.white,
            );
            return "Already";
          } else {
            Get.back();
            Fluttertoast.showToast(msg: "Something went wrong");
            return "";
          }
        }
        Get.back();
        Fluttertoast.showToast(msg: "Something went wrong");
        return "";
      } else if (response.statusCode == 404) {
        Get.back();
        if (jsonData['message'] != null) {
          Fluttertoast.showToast(msg: jsonData['message']);
          Fluttertoast.showToast(msg: "You are expired, Contact Admin");
          Get.to(const LoginScreen());
          return "";
        }
      } else {
        Get.back();
        Fluttertoast.showToast(msg: "Something went wrong");
        return "";
      }
      return "";
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Attendance>> getStudentAttendance(
      String month, String year, String id) async {
    List<Attendance> list = [];
    String gymId = Commons.member.gymId;
    try {
      final response = await http.get(
        Uri.parse(
            '${Commons.host}/Test/getAttendanceByMonth.php?id=$id&gymId=$gymId&month=$month&year=$year'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (json.decode(response.body)['message'] ==
            "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Attendance>.from(
              l.map((model) => Attendance.fromJson(model)));
        }
        return list;
      } else if (response.statusCode == 404) {
        // Get.snackbar("Failed", "No Records Found");
        return list;
      } else {
        Get.snackbar("Failed", "Oops!, Something went wrong");
        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  String convertDateToReadable(String inputDate) {
    try {
      DateTime parsedDate = DateFormat('dd-MM-yyyy').parse(inputDate);
      return DateFormat('dd MMMM, yyyy').format(parsedDate);
    } catch (e) {
      return 'Invalid date';
    }
  }
}
