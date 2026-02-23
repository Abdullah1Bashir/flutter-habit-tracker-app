import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool filled;
  final Color? fillColor;
  final FocusNode? focusNode;
  final int maxLines;
  final onChanged;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;

  const CustomTextFiled({
    super.key,
    required this.controller,
    required this.hintText,
    required this.filled,
    this.fillColor,
    this.focusNode,
    this.maxLines = 1,
    this.textInputAction,
    this.onFieldSubmitted,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      controller: controller,
      focusNode: focusNode,
      maxLines: maxLines,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,
      cursorColor: Color(0xFF9DB9A8),
      style: TextStyle(color: Color(0xFF9DB9A8)),
      decoration: InputDecoration(
        hintText: hintText,
        filled: filled,
        fillColor: fillColor,
        hintStyle: TextStyle(color: Color(0xFF9DB9A8), fontSize: 17),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white24),
        ),
      ),
    );
  }
}
