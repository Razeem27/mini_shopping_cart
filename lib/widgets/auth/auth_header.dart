import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subTitle;
  const AuthHeader({super.key, required this.title,required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 50,
            color: Colors.black,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          subTitle,
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
      ],
    );
  }
}
