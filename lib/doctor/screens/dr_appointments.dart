import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pregancydoctor/constants.dart';
import 'package:pregancydoctor/core/core.dart';

class doctor_appointments extends StatefulWidget {
  const doctor_appointments({Key? key}) : super(key: key);
  static String appointmentsidd = 'appointment';

  @override
  State<doctor_appointments> createState() => _doctor_appointmentsState();
}

class _doctor_appointmentsState extends State<doctor_appointments> {
  Timestamp created_At=Timestamp.now();
  final CollectionReference drappointmentssref = FirebaseFirestore.instance.collection("appointments");

  addDrAppointments(context) async {

    await drappointmentssref .add({
      'created_at':created_At,
      "saturday from":  DateTime.now().copyWith(hour: Time.hour ,minute: Time.minute).toString(),
      "saturday to":DateTime.now().copyWith(hour: Times.hour ,minute: Times.minute).toString(),
      " sunday from":DateTime.now().copyWith(hour: Timess.hour ,minute: Timess.minute).toString(),
          "saturday to":DateTime.now().copyWith(hour: Timesss.hour ,minute: Timesss.minute).toString(),
          " monday from":DateTime.now().copyWith(hour: Timessss.hour ,minute: Timessss.minute).toString(),
          "  monday to":DateTime.now().copyWith(hour: Timesssss.hour ,minute: Timesssss.minute).toString(),
          "thuesday from":DateTime.now().copyWith(hour: Timessssss.hour ,minute: Timessssss.minute).toString(),
          " tuesday to":DateTime.now().copyWith(hour: Timesssssss.hour ,minute: Timesssssss.minute).toString(),
          "wednesday from":DateTime.now().copyWith(hour: Timessssssss.hour ,minute: Timessssssss.minute).toString(),
          "wednseday to":DateTime.now().copyWith(hour: Timesssssssss.hour ,minute: Timesssssssss.minute).toString(),
          "thursday from":DateTime.now().copyWith(hour: Timessssssssss.hour ,minute: Timessssssssss.minute).toString(),
          "thursday to":DateTime.now().copyWith(hour: Timesssssssssss.hour ,minute: Timesssssssssss.minute).toString(),
          "friday from":DateTime.now().copyWith(hour: Timessssssssssss.hour ,minute: Timessssssssssss.minute).toString(),
          "friday to":DateTime.now().copyWith(hour: Timesssssssssssss.hour ,minute: Timesssssssssssss.minute).toString(),
      "userid": FirebaseAuth.instance.currentUser?.uid
    });
  }

  TimeOfDay Time = TimeOfDay.now();
  TimeOfDay Times = TimeOfDay.now();
  TimeOfDay Timess = TimeOfDay.now();
  TimeOfDay Timesss = TimeOfDay.now();
  TimeOfDay Timessss = TimeOfDay.now();
  TimeOfDay Timesssss = TimeOfDay.now();
  TimeOfDay Timessssss = TimeOfDay.now();
  TimeOfDay Timesssssss = TimeOfDay.now();
  TimeOfDay Timessssssss = TimeOfDay.now();
  TimeOfDay Timesssssssss = TimeOfDay.now();
  TimeOfDay Timessssssssss = TimeOfDay.now();
  TimeOfDay Timesssssssssss = TimeOfDay.now();
  TimeOfDay Timessssssssssss = TimeOfDay.now();
  TimeOfDay Timesssssssssssss = TimeOfDay.now();

  Future<TimeOfDay?> pickTime() => showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: Time.hour, minute: Time.minute));
  @override
  Widget build(BuildContext context) {
    print(DateTime.march);
    // var hour = Time.hour.toString().padLeft(2, '0');
    // var minute = Time.minute.toString().padLeft(2, '0');
    // var hours = Times.hour.toString().padLeft(2, '0');
    // var minutes = Times.minute.toString().padLeft(2, '0');
    // var hourss = Timess.hour.toString().padLeft(2, '0');
    // var minutess = Timess.minute.toString().padLeft(2, '0');
    // var hoursss = Timesss.hour.toString().padLeft(2, '0');
    // var minutesss = Timesss.minute.toString().padLeft(2, '0');
    // var hourssss = Timessss.hour.toString().padLeft(2, '0');
    // var minutessss = Timessss.minute.toString().padLeft(2, '0');
    // var hoursssss = Timesssss.hour.toString().padLeft(2, '0');
    // var minutesssss = Timesssss.minute.toString().padLeft(2, '0');
    // var hourssssss = Timessssss.hour.toString().padLeft(2, '0');
    // var minutessssss = Timessssss.minute.toString().padLeft(2, '0');
    // var hoursssssss = Timesssssss.hour.toString().padLeft(2, '0');
    // var minutesssssss = Timesssssss.minute.toString().padLeft(2, '0');
    // var hourssssssss = Timessssssss.hour.toString().padLeft(2, '0');
    // var minutessssssss = Timessssssss.minute.toString().padLeft(2, '0');
    // var hoursssssssss = Timesssssssss.hour.toString().padLeft(2, '0');
    // var minutesssssssss = Timesssssssss.minute.toString().padLeft(2, '0');
    // var hourssssssssss = Timessssss.hour.toString().padLeft(2, '0');
    // var minutessssssssss = Timessssss.minute.toString().padLeft(2, '0');
    // var hoursssssssssss = Timesssssss.hour.toString().padLeft(2, '0');
    // var minutesssssssssss = Timesssssss.minute.toString().padLeft(2, '0');
    // var hourssssssssssss = Timessssssss.hour.toString().padLeft(2, '0');
    // var minutessssssssssss = Timessssssss.minute.toString().padLeft(2, '0');
    // var hoursssssssssssss = Timesssssssss.hour.toString().padLeft(2, '0');
    // var minutesssssssssssss = Timesssssssss.minute.toString().padLeft(2, '0');
    return Scaffold(
      appBar: AppBar(
        title: Text('appointments'),
        backgroundColor: kprimarycolor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Saturday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var time = await pickTime();
                        if (time == null) return;
                        setState(() {
                          Time = time;

                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Time.hour ,minute: Time.minute).toString() )

                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var times = await pickTime();
                        if (times == null) return;
                        setState(() {
                          Times = times;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Times.hour ,minute: Times.minute).toString()),
                    ),)
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Sunday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 60,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timess = await pickTime();
                        if (timess == null) return;
                        setState(() {
                          Timess = timess;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timess.hour ,minute: Timess.minute).toString()),
                    ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesss = await pickTime();
                        if (timesss == null) return;
                        setState(() {
                          Timesss = timesss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesss.hour ,minute: Timesss.minute).toString()),
                    ),
                    )
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Monday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 55,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timessss = await pickTime();
                        if (timessss == null) return;
                        setState(() {
                          Timessss = timessss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timessss.hour ,minute: Timessss.minute).toString())),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesssss = await pickTime();
                        if (timesssss == null) return;
                        setState(() {
                          Timesssss = timesssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesssss.hour ,minute: Timesssss.minute).toString())),
                    ),
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Teusday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 55,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timessssss = await pickTime();
                        if (timessssss == null) return;
                        setState(() {
                          Timessssss = timessssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timessssss.hour ,minute: Timessssss.minute).toString())),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesssssss = await pickTime();
                        if (timesssssss == null) return;
                        setState(() {
                          Timesssssss = timesssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesssssss.hour ,minute: Timesssssss.minute).toString())),
                    ),
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Wednesday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 35,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timessssssss = await pickTime();
                        if (timessssssss == null) return;
                        setState(() {
                          Timessssssss = timessssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timessssssss.hour ,minute: Timessssssss.minute).toString()),)
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesssssssss = await pickTime();
                        if (timesssssssss == null) return;
                        setState(() {
                          Timesssssssss = timesssssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesssssssss.hour ,minute: Timesssssssss.minute).toString())),
                    ),
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Thursday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timessssssssss = await pickTime();
                        if (timessssssssss == null) return;
                        setState(() {
                          Timessssssssss = timessssssssss;
                        });
                      },
                      // child: Text(
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timessssssssss.hour ,minute: Timessssssssss.minute).toString())),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesssssssssss = await pickTime();
                        if (timesssssssssss == null) return;
                        setState(() {
                          Timesssssssssss = timesssssssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesssssssssss.hour ,minute: Timesssssssssss.minute).toString())),
                    ),
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 40,
                child: Row(
                  children: [
                    Text(
                      'Friday',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      width: 70,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timessssssssssss = await pickTime();
                        if (timessssssssssss == null) return;
                        setState(() {
                          Timessssssssssss = timessssssssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timessssssssssss.hour ,minute: Timessssssssssss.minute).toString())),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'to',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        var timesssssssssssss = await pickTime();
                        if (timesssssssssssss == null) return;
                        setState(() {
                          Timesssssssssssss = timesssssssssssss;
                        });
                      },
                      // child: Text(
                      //     '${dateTime.year}/${dateTime.month}/${dateTime.day}${dateTime.day}/${dateTime.hour}'))
                      child: Text(dateTimeFormat(DateTime.now().copyWith(hour: Timesssssssssssss.hour ,minute: Timesssssssssssss.minute).toString())),
                    ),
                  ],
                ),

              ),
              MaterialButton(
                  child: Text('Submit'),
                  textColor: Colors.white,
                  color: Color(0xFFE57A7A),


                  onPressed: (){
                    addDrAppointments(context);
                    //Navigator.push(context, MaterialPageRoute(builder: (context)=>doctor_appointments()));
                  })
            ],
          ),
        ),
      ),
    );
  }
}


