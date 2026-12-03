import 'package:flutter/material.dart';

class textfield extends StatelessWidget {
  textfield({super.key, required this.hinttext});
  String? hinttext;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: true,
      decoration: InputDecoration(
          prefixIcon: const Icon(Icons.person),
          hintText: hinttext,
          border: const OutlineInputBorder(borderSide: BorderSide(width: 1))),
    );
  }
}
