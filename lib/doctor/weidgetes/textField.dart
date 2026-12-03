import 'package:flutter/material.dart';

class textFeild extends StatelessWidget {
   textFeild({super.key, this.hintText}) ;
String? hintText;
//final List<Icon>iconsImage=[
  //Icon(Icons.email),
  //Icon(Icons.password),

//];


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70),
      child: TextField(
        decoration: InputDecoration(


          filled:true,
          fillColor: const Color(0xFFD9D9D9
          ),
          hintText: hintText,
          hintStyle: const TextStyle(
            fontFamily: 'Lemon',
            color: Color(0xFFE57A7A

            )
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                  color: Colors.white
              )
          ),
          border: const OutlineInputBorder(
              borderSide: BorderSide(
                  color: Colors.pinkAccent
              )
          ),


        ),
      ),
    );
  }
}
