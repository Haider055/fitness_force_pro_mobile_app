import 'package:cfc_student_app/Controllers/MarkAttendanceController.dart';
import 'package:cfc_student_app/Models/Attendance.dart';
import 'package:cfc_student_app/Others/Commons.dart';
import 'package:cfc_student_app/Others/HeadingTextW600.dart';
import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyAttendance extends StatefulWidget {
  const MyAttendance({super.key});

  @override
  State<MyAttendance> createState() => _MyAttendanceState();
}

class _MyAttendanceState extends State<MyAttendance> {
  MarkAttendanceController controller = Get.put(MarkAttendanceController());
  bool isLoadingAttendance = true;

  List<Attendance> resultsList = [];
  List<String> daysResultsList = [];
  List<String> daysList = [];
  List<String> weeksList = [];
  int presentDays = 0;
  String userId = "";
  String monthName = "";
  String year = "";

  @override
  void initState() {
    super.initState();
    getSavedInfo();
  }

  List<String> getWeekDaysStartingFrom(String startDay) {
    List<String> allDays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

    // Find the index of the starting day
    int startIndex = allDays.indexOf(startDay);

    if (startIndex == -1) {
      throw ArgumentError("Invalid day name: $startDay");
    }

    // Reorder the list to start from the specified day
    return [
      ...allDays.sublist(startIndex),
      ...allDays.sublist(0, startIndex),
    ];
  }

  String getFirstDayNameOfMonth(int year, int month) {
    DateTime firstDay = DateTime(year, month, 1);
    return DateFormat('E')
        .format(firstDay); // returns short name like Mon, Tue, etc.
  }

  void getSavedInfo() async {
    userId = Commons.member.id;

    DateTime now = DateTime.now();
    monthName = DateFormat('MMMM').format(now);
    year = DateFormat('y').format(now);
    prepareListAndFetch();
  }

  void prepareListAndFetch() async {
    int yearInt = int.parse(year);
    int monthInt = DateFormat('MMMM').parse(monthName).month;
    int daysInMonth = DateTime(yearInt, monthInt + 1, 0).day;
    weeksList =
        getWeekDaysStartingFrom(getFirstDayNameOfMonth(yearInt, monthInt));

    if (monthName.isNotEmpty && year.isNotEmpty && userId.isNotEmpty) {
      resultsList =
          await controller.getStudentAttendance(monthName, year, userId);
    } else {
      Fluttertoast.showToast(msg: "Data is empty");
      return;
    }

    presentDays = resultsList.length;

    for (var i = 0; i < resultsList.length; i++) {
      daysResultsList.add(resultsList.elementAt(i).date!);
    }

    setState(() {
      isLoadingAttendance = false;
      daysList = List.generate(daysInMonth, (index) {
        DateTime date = DateTime(yearInt, monthInt, index + 1);
        return DateFormat('dd MMMM, yyyy').format(date);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    int absentDays = daysList.length - presentDays;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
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
                      text: "Monthly Attendance",
                      size: 20,
                      color: MyColors.blackColor,
                      centerAlign: false),
                  SizedBox(
                    width: 16,
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            isLoadingAttendance
                ? Expanded(
                    child: const Center(child: CircularProgressIndicator()))
                : SizedBox(),

            // Month Header
            isLoadingAttendance
                ? SizedBox()
                : Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.calendar_month, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            "$monthName $year",
                            style: const TextStyle(
                                fontFamily: "Poppins",
                                fontWeight: FontWeight.w500,
                                fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),

            // Summary counts
            isLoadingAttendance
                ? SizedBox()
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color(MyColors.presentGreen),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                "Present: $presentDays",
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Poppins",
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                "Absent: ${absentDays.toString().padLeft(2, '0')}",
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Poppins",
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

            const SizedBox(height: 10),

            // Weekday Header
            isLoadingAttendance
                ? SizedBox()
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 19.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(weeksList[0],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[1],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[2],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[3],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[4],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[5],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                        Text(weeksList[6],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontFamily: "Poppins",
                            )),
                      ],
                    ),
                  ),

            const SizedBox(height: 10),

            // Calendar Grid
            isLoadingAttendance
                ? SizedBox()
                : Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: daysList.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 9,
                          crossAxisSpacing: 6,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          String dateStr = daysList[index];
                          bool isPresent = daysResultsList.contains(dateStr);

                          return Container(
                            decoration: BoxDecoration(
                              color: isPresent
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: isPresent
                                      ? Colors.green.shade300
                                      : Colors.red.shade300),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  DateFormat('dd').format(
                                      DateFormat('dd MMMM, yyyy')
                                          .parse(dateStr)),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Poppins",
                                      color: Colors.black87),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: isPresent
                                        ? Colors.green.withOpacity(0.2)
                                        : Colors.red.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    isPresent ? 'P' : 'A',
                                    style: TextStyle(
                                      color: isPresent
                                          ? Color(MyColors.textGreen)
                                          : const Color.fromARGB(
                                              255, 228, 31, 17),
                                      fontWeight: FontWeight.w600,
                                      fontFamily: "Poppins",
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
