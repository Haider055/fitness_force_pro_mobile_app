import 'package:cfc_student_app/assets/MyColors.dart';
import 'package:flutter/material.dart';

class HeadingTextW600 extends StatelessWidget {
  final String text;
  final double size;
  final bool centerAlign;
  final int color;
  const HeadingTextW600(
      {required this.text,
      required this.size,
      required this.color,
      required this.centerAlign,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(text,
          textAlign: TextAlign.start,
          style: TextStyle(
              color: Color(color),
              fontSize: size,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins')),
    );
  }
}
