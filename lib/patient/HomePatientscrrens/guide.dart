import 'package:flutter/material.dart';
import 'package:pregancy/generated/l10n.dart';
import 'package:pregancy/patient/housescrrens/guide/anemiahighrisk.dart';
import 'package:pregancy/patient/housescrrens/guide/anemialowrisk.dart';
import 'package:pregancy/patient/housescrrens/guide/diabiteshighrisk.dart';
import 'package:pregancy/patient/housescrrens/guide/diabiteslowrisk.dart';
import 'package:pregancy/patient/housescrrens/guide/genralguide.dart';
import 'package:pregancy/patient/housescrrens/guide/preeclamcyahighrisk.dart';
import 'package:pregancy/patient/housescrrens/guide/preeclamcylowrisk.dart';

import '../constants.dart';
import '../weidgetes/giude_subcontainer.dart';
import '../weidgetes/guide_container.dart';

class guide extends StatefulWidget {
  static String guideid = 'guide';

  @override
  State<guide> createState() => _guideState();
}

class _guideState extends State<guide> {
  bool showguide = false;
  bool showsubcontanierlowrisk = false;
  bool showsubcontanierhighrisk = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kprimarycolor,
        title: Text(AppLocalizations.of(context).guide),
      ),
      body: Column(
        children: [
          GuideContainer(
              text: AppLocalizations.of(context).genralguides,
              onPressed: () {
                setState(
                  () {
                    showguide = !showguide;
                  },
                );
              }),
          Visibility(
              visible: showguide,
              child: Column(
                children: [
                  GuideSubContainer(
                      text: AppLocalizations.of(context).guide,
                      onTap: () {
                        Navigator.pushNamed(context, genralguide.genralguideid);
                      })
                ],
              )),
          GuideContainer(
              onPressed: () {
                setState(
                  () {
                    showsubcontanierlowrisk = !showsubcontanierlowrisk;
                  },
                );
              },
              text: AppLocalizations.of(context).lowrisk),
          Visibility(
              visible: showsubcontanierlowrisk,
              child: Column(
                children: [
                  GuideSubContainer(
                      text: 'Anemia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, anemialowrisk.anemialowriskid);
                      }),
                  GuideSubContainer(
                      text: 'Preeclampsia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, preelcamcyalowrisk.preelcamcyalowriskid);
                      }),
                  GuideSubContainer(
                      text: 'Diabetes',
                      onTap: () {
                        Navigator.pushNamed(
                            context, diabiteslowrisk.diabiteslowriskid);
                      })
                ],
              )),
          GuideContainer(
              onPressed: () {
                setState(
                  () {
                    showsubcontanierhighrisk = !showsubcontanierhighrisk;
                  },
                );
              },
              text: AppLocalizations.of(context).highrisk),
          Visibility(
              visible: showsubcontanierhighrisk,
              child: Column(
                children: [
                  GuideSubContainer(
                      text: 'Anemia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, anemiahighrisk.anemiahighriskid);
                      }),
                  GuideSubContainer(
                      text: 'Preeclampsia',
                      onTap: () {
                        Navigator.pushNamed(
                            context, preelcamcyahighrisk.preelcamcyahighriskid);
                      }),
                  GuideSubContainer(
                      text: 'Diabetes',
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
