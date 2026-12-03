import 'package:flutter/material.dart';
import 'package:pregancy/generated/l10n.dart';
import 'package:pregancy/patient/HomePatientscrrens/analysis.dart';
import 'package:pregancy/patient/HomePatientscrrens/kickcounter.dart';
import 'package:pregancy/patient/HomePatientscrrens/notes/mainnote.dart';

import 'package:pregancy/patient/HomePatientscrrens/qusetions.dart';
import 'package:pregancy/patient/screens/reservations/reservations.dart';
import 'package:pregancy/patient/screens/reservations/rservationrole.dart';

import '../../doctor/house_weidghets/custtom_card.dart';
import 'guide.dart';

class HomePatient extends StatelessWidget {
  static String houseid = 'housepatient';

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              custtomcard(
                cardimage: 'assets/images/guide.jpeg',
                text: AppLocalizations.of(context).guide,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    guide.guideid,
                  );
                },
              ),
              custtomcard(
                cardimage: 'assets/images/notes.jpeg',
                text: AppLocalizations.of(context).notes,
                onTap: () {
                  Navigator.pushNamed(context, mainnote.mainnoteid);
                },
              )
            ],
          ),
        ),
        Expanded(
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              custtomcard(
                cardimage: 'assets/images/reservations.jpeg',
                text: AppLocalizations.of(context).resevations,
                onTap: () {
                  Navigator.pushNamed(
                      context, reservarionrole.reservarionroleid);
                },
              ),
              custtomcard(
                cardimage: 'assets/images/analysis.jpeg',
                text: AppLocalizations.of(context).analysis,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    analysis.analysisid,
                  );
                },
              )
            ],
          ),
        ),
        Expanded(
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              custtomcard(
                cardimage: 'assets/images/questions.jpeg',
                text: AppLocalizations.of(context).questions,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    qusetions.qusetionsid,
                  );
                },
              ),
              custtomcard(
                cardimage: 'assets/images/kick.jpg',
                text: AppLocalizations.of(context).kickounter,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    kickcounter.kickcounterid,
                  );
                },
              )
            ],
          ),
        ),
        // Expanded(
        //   child: Row(
        //     // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     children: [
        //       custtomcard(
        //         cardimage: 'assets/images/appointments.jpeg',
        //         text: 'Pregancy Form',
        //         onTap: () {
        //           Navigator.pushNamed(
        //             context,
        //             pregancyform.pregancyformid,
        //           );
        //         },
        //       ),
        //       custtomcard(
        //         cardimage: 'assets/images/appointments.jpeg',
        //         text: 'page',
        //         onTap: () {
        //           Navigator.pushNamed(
        //             context,
        //             page.pageid,
        //           );
        //         },
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
