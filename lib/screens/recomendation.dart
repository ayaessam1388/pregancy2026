import 'package:flutter/material.dart';
import 'package:pregancy/screens/gyms.dart';
import 'package:pregancy/screens/hospitalis.dart';
import 'package:pregancy/screens/pharmices.dart';
import 'package:pregancy/weidgetes/recomendation_container.dart';

class recomendation extends StatelessWidget {
  static String recomendatiomnid = 'recomendation';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        children: [
          RecContanier(
            onTap: () {
              Navigator.pushNamed(context, hospitalis.hospitalisid);
            },
            text: 'Hospitals',
          ),
          RecContanier(
            onTap: () {
              Navigator.pushNamed(context, gyms.gymsid);
            },
            text: 'Gym',
          ),
          RecContanier(
            onTap: () {
              Navigator.pushNamed(context, pharmicies.pharmiciesid);
            },
            text: 'Pharmacies',
          )
        ],
      ),
    );
  }
}
