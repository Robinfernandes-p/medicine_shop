import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final String phoneNumber;

  const AppHeader({Key? key, required this.phoneNumber}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Welcome Back 👋",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        CircleAvatar(
          backgroundColor: Colors.teal,
          child: Text(
            phoneNumber.isNotEmpty ? phoneNumber[0] : "?",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
