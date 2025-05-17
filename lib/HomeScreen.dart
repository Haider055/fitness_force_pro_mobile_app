import 'package:cfc_student_app/HeadingText.dart';
import 'package:cfc_student_app/Headingdescription.dart';
import 'package:cfc_student_app/MyFeeRecords.dart';
import 'package:cfc_student_app/ScanQRAttendance.dart';
import 'package:cfc_student_app/SendToWA.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userId = "";
  String userName = "";

  @override
  void initState() {
    super.initState();
    getSavedInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset("lib/assets/images/logo.png",
                      fit: BoxFit.contain, height: 50, width: 50),
                ),
                Headingdescription(
                    text: "City Fittness Center", centerAlign: true, size: 20),
                SizedBox(height: 20),
                Column(
                  children: [
                    Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                            padding: const EdgeInsets.only(left: 11.0),
                            child: Text(
                              "ID: $userId",
                              style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 48.0,
                                  fontWeight: FontWeight.w600,
                                  color: Color(MyColors.themeYellowColor)),
                            ))),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 11.0),
                        child: Text(
                          userName,
                          style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 28.0,
                              fontWeight: FontWeight.w500,
                              color: Color(MyColors.themeYellowColor)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                      onPressed: () {
                        Get.to(const QRViewExample());
                      },
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 120.0,
                        child: Card(
                          color: Color(0xFFdbefc4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.qr_code_2_sharp,
                                size: 35,
                                color: Colors.black,
                              ),
                              Text(
                                "Mark Attendance",
                                style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 25.0,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                      )),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: TextButton(
                            onPressed: () {
                              // Get.to(const SendtoWA());
                              Get.to(const MyFeeRecords());
                            },
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: 150.0,
                              child: Card(
                                color: Color(0xFFb9e4ec),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.paid,
                                      size: 35,
                                      color: Colors.black,
                                    ),
                                    Text(
                                      "Fee Records",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 22.0,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                      ),
                      Expanded(
                        flex: 1,
                        child: TextButton(
                            onPressed: () {},
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: 150.0,
                              child: Card(
                                color: Color(0xFFf8d6c1),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.mark_chat_read,
                                      size: 35,
                                      color: Colors.black,
                                    ),
                                    Text(
                                      "Monthly Attendance",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 22.0,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void getSavedInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('id')!;
    userName = prefs.getString('username')!;
    setState(() {});
  }
}
