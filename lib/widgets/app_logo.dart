import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = 80});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/logo.jpg',
      height: height,
      fit: BoxFit.contain,
    );
  }
}