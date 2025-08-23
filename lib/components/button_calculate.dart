import 'package:flutter/material.dart';

import '../constants.dart';

class ButtonCalculate extends StatelessWidget {
  const ButtonCalculate({super.key, required this.onTap, required this.label});

  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: kBottomContainerHeight,
        margin: EdgeInsetsGeometry.directional(top: 10),
        padding: EdgeInsetsGeometry.directional(bottom: 15),
        color: Color(0xFFEB1555),
        width: double.infinity,
        child: Center(child: Text(label, style: kLargeButtonStyled)),
      ),
    );
  }
}