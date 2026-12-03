import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../patient/weidgetes/langdropdown.dart';
import '../weidgetes/aboutapp.dart';
import '../weidgetes/changelangugeprofile.dart';
import '../weidgetes/changeprofile.dart';

import '../weidgetes/profileimage.dart';

import 'change_profile_screen.dart';

class profile extends StatefulWidget {
  static String profileid = 'profile';

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  //final CollectionReference drappointmentssref = FirebaseFirestore.instance.collection("dr");
  // addDrAppointments(context) async {
  //
  //
  //
  //   await drappointmentssref .add({
  //     "saturday from":  dateTime,"saturday to":  dateTimes,
  //     "userid": FirebaseAuth.instance.currentUser?.uid
  //   });}
  // bool lagdropdownvisibility = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              profileimage(),
            ],
          ),
          changeprofileDoctor(),
          Divider(
            color: Colors.grey,
            thickness: 1,
          ),
          aboutapp(),
          Divider(
            color: Colors.grey,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}
