import 'package:flutter/material.dart';
import 'package:pregancy/constants.dart';
import 'package:pregancy/weidgetes/custom_text_field.dart';

class pregancyform extends StatelessWidget {
  static String pregancyformid = 'pregancyform';
//  form fields
  String? name;
  int? Age;
  int? Ageatmarriage;
  String? adress;
  int? husbandage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
            child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        child: Column(
          children: [
            Text(
              'Personal information',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: kprimarycolor),
            ),
            customtextformfield(

              labeltext: 'Name',
              hinttext: 'Name',
              onchanged: (namevalue) {
                name = namevalue;
              },
            ),
            customtextformfield(
              labeltext: 'Age',
              hinttext: 'Age',
              onchanged: (dynamic Agevalue) {
                Age = Agevalue;
              },
            ),
            customtextformfield(
                labeltext: 'Age at Marriage',
                hinttext: 'Age at Marriage',
                onchanged: (dynamic Ageatmarriagevalue) {
                  Ageatmarriage = Ageatmarriagevalue;
                },),
            customtextformfield(
              labeltext: 'Adress',
              hinttext: 'Adress',
              onchanged: (dynamic Adressvalue) {
                adress = Adressvalue;
              },
            ),
            customtextformfield(
              labeltext: 'Husband Age',
              hinttext: 'Husband Age',
              onchanged: (dynamic husbandagevalue) {
                Ageatmarriage = husbandagevalue;
              },
            ),
            customtextformfield(
              labeltext: 'Husband Age',
              hinttext: 'Husband Age',
              onchanged: (dynamic husbandagevalue) {
                Ageatmarriage = husbandagevalue;
              },
            ),
          ],
        ),
      ),
    )));
  }
}
