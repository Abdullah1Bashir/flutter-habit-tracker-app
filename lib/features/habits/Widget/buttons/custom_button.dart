import 'package:flutter/material.dart';

import '../../../../core/Extension/space_exs.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;
  final double height;
  final double width;
  final Color color;
  final TextStyle? textStyle;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.height,
    required this.width,
    required this.color,
    required this.icon,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: textStyle?.color ?? Colors.white),
              8.w,
              Text(text, style: textStyle ?? TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
