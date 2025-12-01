import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';

class HeadingText extends StatelessWidget {
  final String text;
  final double size;
  final bool centerAlign;
  const HeadingText(
      {required this.text,
      required this.size,
      required this.centerAlign,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Text(text,
            textAlign: TextAlign.start,
            style: TextStyle(
                color: const Color(MyColors.themeYellowColor),
                fontSize: size,
                fontWeight: FontWeight.w700,
                fontFamily: 'Poppins')),
      ),
    );
  }
}
