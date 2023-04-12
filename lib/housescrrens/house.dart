import 'package:flutter/material.dart';
import 'package:pregancy/housescrrens/analysis.dart';
import 'package:pregancy/housescrrens/kickcounter.dart';
import 'package:pregancy/housescrrens/notes.dart';

import 'package:pregancy/housescrrens/qusetions.dart';
import 'package:pregancy/housescrrens/reservations.dart';

import '../house_weidghets/custtom_card.dart';
import '../housescrrens/guide.dart';

class house extends StatelessWidget {
  static String houseid = 'house';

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
                text: 'Guide',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    guide.guideid,
                  );
                },
              ),
              custtomcard(
                cardimage: 'assets/images/notes.jpeg',
                text: 'Notes',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    notes.notesid,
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
                cardimage: 'assets/images/reservations.jpeg',
                text: 'Reservations',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    reservations.reservationsid,
                  );
                },
              ),
              custtomcard(
                cardimage: 'assets/images/analysis.jpeg',
                text: 'Analysis',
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
                text: 'Questions',
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    qusetions.qusetionsid,
                  );
                },
              ),
              custtomcard(
                cardimage: 'assets/images/kick.jpg',
                text: 'Kick Counter',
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
