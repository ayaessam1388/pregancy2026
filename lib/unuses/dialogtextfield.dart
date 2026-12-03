import 'package:flutter/material.dart';
import 'package:pregancy/patient/constants.dart';

class dialogtextfield extends StatelessWidget {
  String? hint;
  TextEditingController? controller;
  dialogtextfield({required this.hint, required this.controller});
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        labelText: hint ?? '',
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kprimarycolor, width: 1.5),
          borderRadius: BorderRadius.circular(
            10.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kprimarycolor, width: 1.5),
          borderRadius: BorderRadius.circular(
            10.0,
          ),
        ),
      ),
    );
  }
}
