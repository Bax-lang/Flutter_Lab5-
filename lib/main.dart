import 'package:flutter/material.dart';
import 'gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientContainer([
          Color(0xFF0F2027),
          Color(0xFF203A43),
          Color(0xFF2C5364),
        ]),
      ),
    ),
  );
}
