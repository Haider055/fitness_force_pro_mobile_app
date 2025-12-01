import 'dart:convert';

import 'package:cfc_student_app/Models/FeeRecord.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class FeeRecordsController extends GetxController {
  Future<List<FeeRecord>> pleaseGetRecords(String id) async {
    List<FeeRecord> list = [];
    String gymId = Commons.member.gymId;
    try {
      final response = await http.get(
        Uri.parse(
            '${Commons.host}/Test/getStudentFeeRecords.php?id=$id&gymId=$gymId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          List<dynamic> dataList = jsonData['data'];
          for (var item in dataList) {
            list.add(FeeRecord.fromJson(item));
          }

          return list;
        } else {
          Fluttertoast.showToast(
            msg: "Error",
            toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
            gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
            backgroundColor: Colors.black54,
            textColor: Colors.white,
            fontSize: 16.0,
          );
          return list;
        }
      } else if (response.statusCode == 404) {
        Fluttertoast.showToast(
          msg: "Records Not Found",
          toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
          gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        return list;
      } else {
        Fluttertoast.showToast(
          msg: "Something went wrong",
          toastLength: Toast.LENGTH_SHORT, // or Toast.LENGTH_LONG
          gravity: ToastGravity.BOTTOM, // Change to TOP, CENTER, etc.
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
