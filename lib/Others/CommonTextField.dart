import 'package:flutter/material.dart';

class CommonTextField extends StatefulWidget {
  final String hint;
  final Icon prefixIcon;
  final bool needPasswordSuffixIcon;
  final bool needprefixIcon;
  final TextEditingController controller;

  const CommonTextField({
    super.key,
    required this.hint,
    required this.controller,
    required this.needprefixIcon,
    required this.prefixIcon,
    required this.needPasswordSuffixIcon,
  });

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  late bool _isPasswordHidden;
  late bool needPasswordSuffixIcon;
  late bool needPrefixIcon;
  String hintText = "";
  late Icon prefixIcon;
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();

    hintText = widget.hint; // Initialize state variable with the passed hint
    prefixIcon = widget.prefixIcon;
    _isPasswordHidden = false;
    needPasswordSuffixIcon = widget.needPasswordSuffixIcon;
    needPrefixIcon = widget.needprefixIcon;
    controller = widget.controller;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Padding(
      padding: const EdgeInsets.only(left: 19.0, right: 19.0),
      child: TextField(
        obscuringCharacter: "*",
        controller: controller,
        obscureText: widget.needPasswordSuffixIcon ? _isPasswordHidden : false,
        decoration: InputDecoration(
          hintText: hintText,
          filled: true, // Enables the background color
          fillColor: Color(0xFFfbffcc),
          hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.0,
              color: Color(0x66000000),
              fontWeight: FontWeight.w400),
          prefixIcon: needPrefixIcon ? prefixIcon : null,
          prefixIconColor: Color(0x66000000),
          suffixIcon: needPasswordSuffixIcon
              ? IconButton(
                  icon: Icon(
                    _isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordHidden = !_isPasswordHidden;
                    });
                  },
                )
              : null,
          suffixIconColor: Color(0x66000000),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 14.0,
          ),
        ),
      ),
    ));
  }
}
