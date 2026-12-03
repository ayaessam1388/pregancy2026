import 'package:flutter/material.dart';
import 'package:pregancy/doctor/constants.dart';

import '../screens/change_profile_screen.dart';

class changeprofileDoctor extends StatelessWidget {
  static String changeprofileid = 'changeprofile';
  const changeprofileDoctor({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.edit_note_rounded,
          color: kprimarycolor,
          size: 35,
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            height: 50,
            alignment: AlignmentDirectional.centerStart,
            child: MaterialButton(
              onPressed: () {
                Navigator.pushNamed(
                    context, ChangeDoctorProfile.ChangeDoctorProfileid);
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (BuildContext context) {
                //   return ChangeDoctorProfile();
                // }));
              },
              child: const Text(
                ' Change profile',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
