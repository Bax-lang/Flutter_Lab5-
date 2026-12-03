import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  const StyledText(this.text, {this.fontSize = 22, super.key});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
