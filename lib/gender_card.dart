import 'package:flutter/material.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({super.key, required this.genderIcon, required this.text});

  final IconData genderIcon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(genderIcon, size: 80),
        SizedBox(height: 15),
        Text(
          text,
          style: TextStyle(
            fontSize: 18,
            color: Color(0xFF8D8F98),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
