import 'package:flutter/material.dart';

class AuthBackground extends StatelessWidget {
  final Size size;

  const AuthBackground({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(height: size.height * 0.4, color: const Color(0xFFF8BB3E)),
        Expanded(child: Container(color: Colors.white)),
      ],
    );
  }
}
