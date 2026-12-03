import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../core/core.dart';
import '../../constants.dart';
import '../../../core/globalData.dart';

class reserveDetails extends StatefulWidget {
  reserveDetails({Key? key, this.userItem}) : super(key: key);
  Map<String, dynamic>? userItem;
  @override
  State<reserveDetails> createState() => _reserveDetailsState();
}

class _reserveDetailsState extends State<reserveDetails> {
  List<DateTime> reservationAvailableTimes = [];
  int countAvailableTimes = 0;
  int detectionTime = 30;

  DateTime? selectedTime;
  String? doctoruserid;
  String? patientid;
  String? patientName;

  @override
  void initState() {
    super.initState();
    DateTime? startTime;
    DateTime? endTime;
    try {
      startTime = DateTime.parse(widget.userItem!["${getToDayName()} from"]);
      endTime = DateTime.parse(widget.userItem!["${getToDayName()} to"]);
    } catch (e) {}
    if (startTime != null && endTime != null) {
      calcTime(startTime, endTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctor Profile'),
        backgroundColor: kprimarycolor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Text(
              "${widget.userItem!['username']}",
              style: TextStyle(
                  color: kprimarycolor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              "university: ${widget.userItem!['University']}",
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 18,
              ),
            ),
            Text(
              "Graduation year:${widget.userItem!['Graduation Year']}",
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 18,
              ),
            ),
            Text(
              "clinic location:${widget.userItem!['Clinic Location']}",
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 18,
              ),
            ),
            Text(
              "Ticket Price:${widget.userItem!['Ticket Price']}",
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 18,
              ),
            ),
            SizedBox(height: 40),
            if (reservationAvailableTimes.isNotEmpty)
              StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('doctor_reservations')
                      .where("doctorid", isEqualTo: widget.userItem!['userid'])
                      .snapshots(),
                  builder: (context, snapshot) {
                    List<DateTime> data = [];
                    if (snapshot.data != null) {
                      data = snapshot.data!.docs
                          .map((e) => DateTime.parse(
                              (e.data() as Map<String, dynamic>)["time"]
                                  .toString()))
                          .toList();
                    }

                    return Container(
                      height: 100,
                      child: ListView.builder(
                          itemBuilder: (context, index) {
                            DateTime item = reservationAvailableTimes[index];
                            return InkWell(
                              onTap: data.contains(item)
                                  ? null
                                  : () {
                                      selectedTime = item;
                                      doctoruserid =
                                          widget.userItem!['userid']!;
                                      patientid = globalData.userData!["userid"]
                                          .toString();
                                      patientName = globalData
                                          .userData!["username"]
                                          .toString();
                                      setState(() {});
                                    },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: data.contains(item)
                                        ? Colors.grey.shade400
                                        : selectedTime == item &&
                                                widget.userItem!["userid"] ==
                                                    doctoruserid
                                            ? Colors.pink.shade100
                                            : kprimarycolor,
                                    borderRadius: BorderRadius.circular(10)),
                                padding: EdgeInsets.all(20),
                                margin: EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  dateTimeFormat(item.toString()),
                                  style: TextStyle(
                                      color: data.contains(item)
                                          ? Colors.black
                                          : Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            );
                          },
                          itemCount: reservationAvailableTimes.length,
                          scrollDirection: Axis.horizontal),
                    );
                  }),
            SizedBox(
              height: 30,
            ),
            Center(
              child: Container(
                //alignment: AlignmentDirectional.topEnd,
                height: 30,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.circular(10),
                  color: selectedTime == null
                      ? Colors.grey.shade300
                      : kprimarycolor,
                ),
                child: MaterialButton(
                  onPressed: selectedTime == null
                      ? null
                      : () async {
                          FirebaseFirestore.instance
                              .collection('doctor_reservations')
                              .add({
                            "doctorid": doctoruserid,
                            "time": selectedTime.toString(),
                            "userid": patientid,
                            "username": patientName
                          });
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Success"),
                                  content: Text("Saved successfully"),
                                );
                              });
                          // Future.delayed(Duration(seconds: 2), () {
                          //   Navigator.pop(context);
                          // });
                        },
                  child: Text(
                    'Book',
                    style: TextStyle(
                        color:
                            selectedTime == null ? Colors.black : Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  calcTime(DateTime startDate, DateTime endDate) {
    print("fsdfvdfghg" + startDate.toString() + " " + endDate.toString());
    int hours = endDate.hour - startDate.hour;
    double timeInHour = 60 / detectionTime;
    int totalSessions = timeInHour.round() * hours;

    for (int i = 0; i < totalSessions; i++) {
      DateTime sessionTime =
          startDate.add(Duration(minutes: detectionTime * i));
      if (sessionTime.isBefore(endDate)) {
        reservationAvailableTimes.add(sessionTime);
      }
    }

    reservationAvailableTimes.forEach((e) {
      print(e.toString());
    });
  }
}
