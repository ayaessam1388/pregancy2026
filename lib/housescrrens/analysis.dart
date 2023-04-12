import 'package:flutter/material.dart';

//import 'package:login/widgets/navigationBar.dart';

class analysis extends StatefulWidget {
  static String analysisid = 'analysis';

  const analysis({Key? key}) : super(key: key);

  @override
  State<analysis> createState() => _analysisState();
}

class _analysisState extends State<analysis> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Analysis',
          style: TextStyle(fontFamily: 'Lemon', fontWeight: FontWeight.w400),
        ),
        backgroundColor: Color(0xFFE57A7A),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(70),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Color(0xFFE57A7A),
          child: Icon(Icons.upload),
        ),
      ),
    );
  }
}
