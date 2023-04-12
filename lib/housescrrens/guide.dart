import 'package:flutter/material.dart';
import 'package:pregancy/housescrrens/anemiahighrisk.dart';
import 'package:pregancy/housescrrens/anemialowrisk.dart';
import 'package:pregancy/housescrrens/diabiteshighrisk.dart';
import 'package:pregancy/housescrrens/diabiteslowrisk.dart';
import 'package:pregancy/housescrrens/preeclamcyahighrisk.dart';
import 'package:pregancy/housescrrens/preeclamcylowrisk.dart';
import 'package:pregancy/weidgetes/giude_subcontainer.dart';
import 'package:pregancy/weidgetes/guide_container.dart';

import '../constants.dart';

class guide extends StatefulWidget {
  static String guideid = 'guide';

  @override
  State<guide> createState() => _guideState();
}

class _guideState extends State<guide> {
  bool showsubcontanierlowrisk = false;
  bool showsubcontanierhighrisk = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kprimarycolor,
        title: Text(
          'Guide',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          guidecontanier(
              onPressed: () {
                setState(
                  () {
                    showsubcontanierlowrisk = !showsubcontanierlowrisk;
                  },
                );
              },
              text: 'Low Risk'),
          Visibility(
              visible: showsubcontanierlowrisk,
              child: Column(
                children: [
                  guidesubcontanier(
                      text: 'Anemia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, anemialowrisk.anemialowriskid);
                      }),
                  guidesubcontanier(
                      text: 'Preeclampsia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, preelcamcyalowrisk.preelcamcyalowriskid);
                      }),
                  guidesubcontanier(
                      text: 'Diabities',
                      onTap: () {
                        Navigator.pushNamed(
                            context, diabiteslowrisk.diabiteslowriskid);
                      })
                ],
              )),
          guidecontanier(
              onPressed: () {
                setState(
                  () {
                    showsubcontanierhighrisk = !showsubcontanierhighrisk;
                  },
                );
              },
              text: 'High Risk'),
          Visibility(
              visible: showsubcontanierhighrisk,
              child: Column(
                children: [
                  guidesubcontanier(
                      text: 'Anemia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, anemiahighrisk.anemiahighriskid);
                      }),
                  guidesubcontanier(
                      text: 'Preeclampsia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, preelcamcyahighrisk.preelcamcyahighriskid);
                      }),
                  guidesubcontanier(
                      text: 'Diabities',
                      onTap: () {
                        Navigator.pushNamed(
                            context, diabiteshighrisk.diabiteshighriskid);
                      })
                ],
              )),
        ],
      ),
    );
  }
}
