import 'package:flutter/material.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.icon, this.weightChanges});

  final IconData icon;
  final VoidCallback? weightChanges;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: weightChanges,
      shape: CircleBorder(),
      elevation: 3.0,
      constraints: const BoxConstraints(minWidth: 75.0, minHeight: 60.0),
      fillColor: Color(0xff373947),
      child: Icon(icon,size: 36,),
    );
  }
}