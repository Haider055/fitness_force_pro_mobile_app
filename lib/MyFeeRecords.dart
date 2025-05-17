import 'package:cfc_student_app/Controllers/FeeRecordsController.dart';
import 'package:cfc_student_app/HeadingText.dart';
import 'package:cfc_student_app/Headingdescription.dart';
import 'package:cfc_student_app/Models/FeeRecord.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyFeeRecords extends StatefulWidget {
  const MyFeeRecords({super.key});

  @override
  State<MyFeeRecords> createState() => _MyFeeRecordsState();
}

class _MyFeeRecordsState extends State<MyFeeRecords> {
  late List<FeeRecord> items;
  FeeRecordsController controller = Get.put(FeeRecordsController());
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getFeeRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(9.0),
                  child: HeadingText(
                      text: "My Paid Fees", size: 22.0, centerAlign: false),
                ),
                isLoading
                    ? Center(
                        child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      ))
                    : items.length > 0
                        ? Expanded(
                            child: ListView.builder(
                              itemCount:
                                  items.length, // Number of items in the list
                              itemBuilder: (context, index) {
                                return _buildItem(items.elementAt(index));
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

  Widget _buildItem(FeeRecord fee) {
    return Padding(
      padding: const EdgeInsets.only(left: 17.0, right: 17.0, top: 5.0),
      child: Card(
        color: const Color(MyColors.appbackgroundColor),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: Color(MyColors.midGrayColor), width: 0.5),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Headingdescription(
                      text: fee.month!, centerAlign: false, size: 18.0),
                  const SizedBox(width: 6.0),
                  Headingdescription(
                      text: fee.year!, centerAlign: false, size: 15.0),
                ],
              ),
              Row(
                children: [
                  const Headingdescription(
                      text: "Status: Paid", centerAlign: false, size: 15.0),
                  const SizedBox(width: 5.0),
                  Align(
                    alignment: Alignment.topRight,
                    child: Image.asset(
                      "lib/assets/images/done_icon.png",
                      height: 15.0,
                      width: 15.0,
                      fit: BoxFit.contain,
                    ),
                  )
                ],
              ),
              Headingdescription(
                  text: "Amount:  Rs ${fee.amount!}",
                  centerAlign: false,
                  size: 15.0),
              Headingdescription(
                  text: "Paid at: ${fee.recieveDate!}",
                  centerAlign: false,
                  size: 15.0),
            ],
          ),
        ),
      ),
    );
  }

  void getFeeRecords() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getString('id')!;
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
