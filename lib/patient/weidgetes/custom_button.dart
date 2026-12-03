import 'package:flutter/material.dart';
import '../constants.dart';

class custoumbutton extends StatelessWidget {
  custoumbutton({super.key, this.onTap, required this.text});
  String text;
  VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color.fromARGB(255, 233, 221, 221)),
            color: kprimarycolor),
        width: 120,
        height: 50,
        child: Center(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
