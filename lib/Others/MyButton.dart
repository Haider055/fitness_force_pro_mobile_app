import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final int color;
  final int textColor;

  const MyButton(
      {super.key,
      required this.text,
      required this.textColor,
      required this.color,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(color), // White background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9), // Border radius 9
          ),
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: Color(textColor),
            fontFamily: "Poppins",
          ),
        ),
      ),
    );
  }
}
