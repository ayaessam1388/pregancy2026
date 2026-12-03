import 'package:flutter/material.dart';
import 'package:pregancy/constants.dart';

class answer extends StatelessWidget {
  answer({required this.text, required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(40),
          color: Colors.white30,
        ),

        height: 700,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Text(
            text,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black54,
            fontStyle: FontStyle.italic,),
          ),
        ),
      ),
    );
  }
}
