import 'dart:io';

import 'package:cfc_student_app/Controllers/LoginController.dart';
import 'package:cfc_student_app/Controllers/PendingRecordsController.dart';
import 'package:cfc_student_app/LoginScreen.dart';
import 'package:cfc_student_app/MyAttendance.dart';
import 'package:cfc_student_app/MyFeeRecords.dart';
import 'package:cfc_student_app/MyPendingRecords.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/HeadingTextW600.dart';
import 'package:cfc_student_app/Models/Member.dart';
import 'package:cfc_student_app/Others/DbFunctions.dart';
import 'package:cfc_student_app/Others/Headingdescription.dart';
import 'package:cfc_student_app/Others/MyButton.dart';
import 'package:cfc_student_app/ScanQRAttendance.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userId = "";
  String userName = "";
  String userImage = "";
  String upComingFeeDate = "";
  String dueFee = "";
  String password = "";
  RxString numTotalPendingFee = "0".obs;
  final Logincontroller controller = Get.put(Logincontroller());
  PendingRecordsController pendingRecordsController =
      Get.put(PendingRecordsController());
  RxBool upComingFeeDateIsLate = false.obs;

  late Member member;

  @override
  void initState() {
    super.initState();
    getSavedInfo();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        exit(0);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          controller.subsIdTextField.value.text =
                              Commons.member.gymId;
                          controller.idTextField.value.text = Commons.member.id;
                          controller.passwordTextField.value.text =
                              Commons.member.password;
                          await controller.pleaseLoginMember(true);
                        },
                        child: Card(
                          elevation: 0,
                          color: Color(MyColors.grayColor1),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 9.0, right: 9.0, top: 6, bottom: 6),
                            child: SvgPicture.asset(
                                "lib/assets/icons/replayIcon.svg"),
                          ),
                        ),
                      ),
                      SvgPicture.asset(
                        "lib/assets/icons/main_icon_mobile_vi.svg",
                        height: 26,
                        width: MediaQuery.of(context).size.width / 1.5,
                      ),
                      SizedBox(
                        width: 20,
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: Color(MyColors.themeColor).withOpacity(0.25),
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircleAvatar(
                                  radius: 32,
                                  backgroundColor: Colors.grey.shade200,
                                  backgroundImage: NetworkImage(
                                      "${Commons.host}/Test/$userImage"),
                                  // 👆 Replace with your image path
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width / 1.4,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text("Hey, ",
                                            textAlign: TextAlign.start,
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                            style: TextStyle(
                                                color:
                                                    Color(MyColors.blackColor),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Poppins')),
                                        Text("$userName",
                                            textAlign: TextAlign.start,
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                            style: TextStyle(
                                                color:
                                                    Color(MyColors.themeColor),
                                                fontSize: 20,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Poppins')),
                                      ],
                                    ),
                                    HeadingTextW600(
                                        text: "ID: $userId",
                                        size: 18.5,
                                        color: MyColors.blackColor,
                                        centerAlign: false)
                                  ],
                                ),
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12.0, right: 12.0, bottom: 4.0),
                            child: Card(
                              color: Color(MyColors.themeColor),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(40)),
                              elevation: 0,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      "lib/assets/icons/bellIcon.svg",
                                      height: 40,
                                      width: 40,
                                    ),
                                    SizedBox(
                                      width: 12,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text("Upcoming Fee:",
                                            textAlign: TextAlign.start,
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                                color:
                                                    Color(MyColors.whiteColor),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Poppins')),
                                        Text("$upComingFeeDate",
                                            textAlign: TextAlign.start,
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: TextStyle(
                                                color: const Color.fromARGB(
                                                    255, 251, 200, 166),
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'Poppins')),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                DashboardCard(
                  icon: "lib/assets/icons/markattendanceicon.svg",
                  title: "Mark Attendance",
                  color: Colors.purple,
                  onTap: () {
                    if (Commons.member.isActive == "1") {
                      Get.to(
                        const QRViewExample(),
                        transition:
                            Transition.rightToLeft, // Left-to-right animation
                        duration: const Duration(
                            milliseconds: 500), // Optional: animation duration
                      );
                    } else {
                      Fluttertoast.showToast(msg: "You are not Active Member");
                    }
                  },
                ),
                DashboardCard(
                  icon: "lib/assets/icons/monthlyatendanceicon.svg",
                  title: "Monthly Attendance",
                  color: Colors.purple,
                  onTap: () {
                    Get.to(
                      const MyAttendance(),
                      transition:
                          Transition.rightToLeft, // Left-to-right animation
                      duration: const Duration(
                          milliseconds: 500), // Optional: animation duration
                    );
                  },
                ),
                DashboardCard(
                  icon: "lib/assets/icons/feerecord.svg",
                  title: "Fee Record",
                  color: Colors.purple,
                  onTap: () {
                    Get.to(
                      const MyFeeRecords(),
                      transition:
                          Transition.rightToLeft, // Left-to-right animation
                      duration: const Duration(
                          milliseconds: 500), // Optional: animation duration
                    );
                  },
                ),
                Obx(() {
                  return GestureDetector(
                    onTap: () {
                      Get.to(
                        const MyPendingRecords(),
                        transition:
                            Transition.rightToLeft, // Left-to-right animation
                        duration: const Duration(
                            milliseconds: 500), // Optional: animation duration
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFEDEDED),
                            Color.fromARGB(255, 227, 226, 226)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 20.0),
                                child: SvgPicture.asset(
                                  "lib/assets/icons/pendingduesicon.svg",
                                  height: 42,
                                  width: 42,
                                ),
                              ),
                              Align(
                                alignment: Alignment.topLeft,
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width / 2,
                                  child: Text("Pending Dues",
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          color: Color(MyColors.blackColor),
                                          fontSize: 17.5,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins')),
                                ),
                              ),
                              const SizedBox(width: 16),
                            ],
                          ),
                          if (int.tryParse(numTotalPendingFee.value)! > 0)
                            Positioned(
                                right: 0,
                                child: SizedBox(
                                  height: 43,
                                  width: 43,
                                  child: Card(
                                    color: Color(MyColors.themeColor),
                                    child: Center(
                                        child: Text(numTotalPendingFee.value,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                color: const Color(
                                                    MyColors.whiteColor),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Poppins'))),
                                  ),
                                ))
                        ],
                      ),
                    ),
                  );
                }),
                DashboardCard(
                  icon: "lib/assets/icons/storeicon.svg",
                  title: "Store",
                  color: Colors.purple,
                  onTap: () {
                    Fluttertoast.showToast(msg: "Coming soon...");
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getSavedInfo() async {
    try {
      // Commons.showProgressDialog(context);
      member = Commons.member;
      Commons.member = member;
      userId = member.id;
      userName = member.name;
      userImage = member.imageUrl;
      dueFee = member.dueFee;
      password = member.password;
      upComingFeeDate = convertDateToReadable(member.comingFeeDate);
      getNumberOfPendingDues();
      // setState(() {});
      WidgetsBinding.instance.addPostFrameCallback((_) {
        checkUpcomingfee();
      });
    } catch (e) {
      throw Exception(e);
    }
  }

  void checkUpcomingfee() {
    final dateFormat = DateFormat('dd MMM, yyyy');
    DateTime givenDate = dateFormat.parse(upComingFeeDate);
    DateTime now = DateTime.now();

    if (givenDate.isBefore(now)) {
      upComingFeeDateIsLate.value = true;
      Get.defaultDialog(
        backgroundColor: const Color.fromARGB(255, 248, 213, 86),
        titleStyle: const TextStyle(
            fontSize: 20.0, color: Colors.black, fontWeight: FontWeight.w600),
        titlePadding: EdgeInsets.only(top: 16, left: 8.0, right: 8.0),
        title: "Fee Reminder!",
        middleText: "",
        content: Column(
          children: <Widget>[
            Text(
              "Your Fee is due by date, Please clear it as soon as possible.",
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 17.0,
                  fontFamily: 'Poppins'),
            ),
          ],
        ),
        textConfirm: "",
        confirm: SizedBox(
          width: 200,
          child: MyButton(
              text: "OK",
              textColor: MyColors.whiteColor,
              color: MyColors.themeColor,
              onPressed: () async {
                Get.back();
              }),
        ),
        confirmTextColor: Colors.white,
      );
      setState(() {});
    } else {
      upComingFeeDateIsLate.value = false;
    }
  }

  void getNumberOfPendingDues() async {
    try {
      // Commons.showProgressDialog(context);
      numTotalPendingFee.value =
          await pendingRecordsController.pleaseGetRecordsCount(userId);
      // print(numTotalPendingFee.value);
    } catch (e) {
      e.printError();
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

class DashboardCard extends StatelessWidget {
  final String icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFEDEDED), Color.fromARGB(255, 227, 226, 226)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: SvgPicture.asset(
                icon,
                height: 42,
                width: 42,
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2,
                child: Text(title,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                        color: Color(MyColors.blackColor),
                        fontSize: 17.5,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins')),
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}
