import 'package:cfc_student_app/Controllers/FeeRecordsController.dart';
import 'package:cfc_student_app/Controllers/PendingRecordsController.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/HeadingText.dart';
import 'package:cfc_student_app/Others/HeadingTextW600.dart';
import 'package:cfc_student_app/Others/Headingdescription.dart';
import 'package:cfc_student_app/Models/FeeRecord.dart';
import 'package:cfc_student_app/Models/Pending.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class MyPendingRecords extends StatefulWidget {
  const MyPendingRecords({super.key});

  @override
  State<MyPendingRecords> createState() => _MyFeeRecordsState();
}

class _MyFeeRecordsState extends State<MyPendingRecords> {
  late List<Pending> items;
  PendingRecordsController controller = Get.put(PendingRecordsController());
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.whiteColor),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0, top: 3.0),
                          child: SvgPicture.asset(
                            "lib/assets/icons/backIcon.svg",
                            height: 28,
                            width: 28,
                          ),
                        ),
                      ),
                      HeadingTextW600(
                          text: "My Pendings",
                          size: 20,
                          color: MyColors.blackColor,
                          centerAlign: false),
                      SizedBox(
                        width: 16,
                      )
                    ],
                  ),
                ),
                isLoading
                    ? Expanded(
                        child: Center(
                            child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: CircularProgressIndicator(
                            color: Color(MyColors.themeColor),
                          ),
                        )),
                      )
                    : items.length > 0
                        ? Expanded(
                            child: ListView.builder(
                              itemCount:
                                  items.length, // Number of items in the list
                              itemBuilder: (context, index) {
                                return _buildItem(
                                    items.elementAt(index), index);
                              },
                            ),
                          )
                        : Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 32),
                              child: Headingdescription(
                                  text: "No Records Found",
                                  centerAlign: false,
                                  size: 16),
                            ),
                          ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildItem(Pending fee, int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: index / 2 != 0
              ? Colors.white
              : Color(MyColors.gray30).withOpacity(0.3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 3.0, right: 3.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8.0),
                      bottomRight: Radius.circular(8.0)),
                ),
                alignment: Alignment.center,
                child: Text(
                  fee.regarding!,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  fee.status == "1"
                      ? Text(
                          "Received by: ${fee.takenBy}",
                          style: const TextStyle(
                              fontSize: 14.5,
                              fontFamily: "Poppins",
                              color: Colors.black87,
                              fontWeight: FontWeight.w500),
                        )
                      : SizedBox(),
                  const SizedBox(height: 4),
                  Text(
                    "TotalAmount: ${fee.totalAmount}",
                    style: const TextStyle(
                        fontSize: 14.5,
                        color: Colors.black87,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Date: ${fee.date}",
                    style: TextStyle(
                      color: Colors.grey.shade800,
                      fontSize: 13,
                      fontFamily: "Poppins",
                    ),
                  ),
                  const SizedBox(height: 4),
                  fee.status == "1"
                      ? Text(
                          "Paid Date: ${fee.recieveDate}",
                          style: TextStyle(
                            color: Colors.grey.shade800,
                            fontSize: 13,
                            fontFamily: "Poppins",
                          ),
                        )
                      : SizedBox(),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      fee.status == "1"
                          ? Card(
                              color: Colors.green,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(6)),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 5.0, right: 4.0, top: 2, bottom: 2),
                                child: SvgPicture.asset(
                                    "lib/assets/icons/paidwithtickicon.svg"),
                              ),
                            )
                          : Card(
                              color: Colors.red,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadiusGeometry.circular(6)),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 5.0, right: 4.0, top: 2, bottom: 2),
                                child: Text(
                                  "Pending...",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Poppins",
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13),
                                ),
                              ),
                            ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 4.0),
                        child: Text(
                          "Rs ${fee.pendingAmount}/-",
                          style: const TextStyle(
                              color: Colors.purple,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Poppins",
                              fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void getRecords() async {
    String userId = Commons.member.id;
    items = await controller.pleaseGetRecords(userId);
    if (items != null) {
      setState(() {
        items = items.reversed.toList();
        isLoading = false;
      });
    } else {
      Fluttertoast.showToast(msg: "Error");
    }
  }
}
