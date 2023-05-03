// import 'package:flutter/material.dart';
// import 'package:pregancy/constants.dart';
// import 'package:table_calendar/table_calendar.dart';

// class calendar extends StatefulWidget {
//   const calendar({Key? key}) : super(key: key);

//   @override
//   _calendarState createState() => _calendarState();
// }

// class _calendarState extends State<calendar> {
//   final todaysDate = DateTime.now();
//   var _focusedCalendarDate = DateTime.now();
//   final _initialCalendarDate = DateTime(2000);
//   final _lastCalendarDate = DateTime(2050);
//   DateTime? selectedCalendarDate;
//   final titleController = TextEditingController();
//   final descpController = TextEditingController();

//   late Map<DateTime, List<MyEvents>> mySelectedEvents;

//   @override
//   void initState() {
//     selectedCalendarDate = _focusedCalendarDate;
//     mySelectedEvents = {};
//     super.initState();
//   }

//   @override
//   void dispose() {
//     titleController.dispose();
//     descpController.dispose();
//     super.dispose();
//   }

//   List<MyEvents> _listOfDayEvents(DateTime dateTime) {
//     return mySelectedEvents[dateTime] ?? [];
//   }

//   _showAddEventDialog() async {
//     await showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//               title: const Text('New Event'),
//               content: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   buildTextField(
//                       controller: titleController, hint: 'Enter Title'),
//                   const SizedBox(
//                     height: 20.0,
//                   ),
//                   buildTextField(
//                       controller: descpController, hint: 'Enter Description'),
//                 ],
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Cancel'),
//                 ),
//                 TextButton(
//                   onPressed: () {
//                     if (titleController.text.isEmpty &&
//                         descpController.text.isEmpty) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Please enter title & description'),
//                           duration: Duration(seconds: 3),
//                         ),
//                       );
//                       //Navigator.pop(context);
//                       return;
//                     } else {
//                       setState(() {
//                         if (mySelectedEvents[selectedCalendarDate] != null) {
//                           mySelectedEvents[selectedCalendarDate]?.add(MyEvents(
//                               eventTitle: titleController.text,
//                               eventDescp: descpController.text));
//                         } else {
//                           mySelectedEvents[selectedCalendarDate!] = [
//                             MyEvents(
//                                 eventTitle: titleController.text,
//                                 eventDescp: descpController.text)
//                           ];
//                         }
//                       });

//                       titleController.clear();
//                       descpController.clear();

//                       Navigator.pop(context);
//                       return;
//                     }
//                   },
//                   child: const Text('Add'),
//                 ),
//               ],
//             ));
//   }

//   Widget buildTextField(
//       {String? hint, required TextEditingController controller}) {
//     return TextField(
//       controller: controller,
//       textCapitalization: TextCapitalization.words,
//       decoration: InputDecoration(
//         labelText: hint ?? '',
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: kprimarycolor, width: 1.5),
//           borderRadius: BorderRadius.circular(
//             10.0,
//           ),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(color: kprimarycolor, width: 1.5),
//           borderRadius: BorderRadius.circular(
//             10.0,
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddEventDialog(),
//         label: const Text('Add Event'),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Card(
//               margin: const EdgeInsets.all(8.0),
//               elevation: 5.0,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.all(
//                   Radius.circular(10),
//                 ),
//                 side: BorderSide(color: kprimarycolor, width: 2.0),
//               ),
//               child: TableCalendar(
//                 focusedDay: _focusedCalendarDate,
//                 // today's date
//                 firstDay: _initialCalendarDate,
//                 // earliest possible date
//                 lastDay: _lastCalendarDate,
//                 // latest allowed date
//                 calendarFormat: CalendarFormat.month,
//                 // default view when displayed
//                 // default is Saturday & Sunday but can be set to any day.
//                 // instead of day number can be mentioned as well.
//                 weekendDays: const [DateTime.sunday, 6],
//                 // default is Sunday but can be changed according to locale
//                 startingDayOfWeek: StartingDayOfWeek.monday,
//                 // height between the day row and 1st date row, default is 16.0
//                 daysOfWeekHeight: 40.0,
//                 // height between the date rows, default is 52.0
//                 rowHeight: 60.0,
//                 // this property needs to be added if we want to show events
//                 eventLoader: _listOfDayEvents,
//                 // Calendar Header Styling
//                 headerStyle: const HeaderStyle(
//                   titleTextStyle:
//                       TextStyle(color: kprimarycolor, fontSize: 20.0),
//                   decoration: BoxDecoration(
//                       color: kprimarycolor,
//                       borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(10),
//                           topRight: Radius.circular(10))),
//                   formatButtonTextStyle:
//                       TextStyle(color: kprimarycolor, fontSize: 16.0),
//                   formatButtonDecoration: BoxDecoration(
//                     color: kprimarycolor,
//                     borderRadius: BorderRadius.all(
//                       Radius.circular(5.0),
//                     ),
//                   ),
//                   leftChevronIcon: Icon(
//                     Icons.chevron_left,
//                     color: kprimarycolor,
//                     size: 28,
//                   ),
//                   rightChevronIcon: Icon(
//                     Icons.chevron_right,
//                     color: kprimarycolor,
//                     size: 28,
//                   ),
//                 ),
//                 // Calendar Days Styling
//                 daysOfWeekStyle: const DaysOfWeekStyle(
//                   // Weekend days color (Sat,Sun)
//                   weekendStyle: TextStyle(color: kprimarycolor),
//                 ),
//                 // Calendar Dates styling
//                 calendarStyle: const CalendarStyle(
//                   // Weekend dates color (Sat & Sun Column)
//                   weekendTextStyle: TextStyle(color: kprimarycolor),
//                   // highlighted color for today
//                   todayDecoration: BoxDecoration(
//                     color: kprimarycolor,
//                     shape: BoxShape.circle,
//                   ),
//                   // highlighted color for selected day
//                   selectedDecoration: BoxDecoration(
//                     color: kprimarycolor,
//                     shape: BoxShape.circle,
//                   ),
//                   markerDecoration: BoxDecoration(
//                       color: kprimarycolor, shape: BoxShape.circle),
//                 ),
//                 selectedDayPredicate: (currentSelectedDate) {
//                   // as per the documentation 'selectedDayPredicate' needs to determine
//                   // current selected day
//                   return (isSameDay(
//                       selectedCalendarDate!, currentSelectedDate));
//                 },
//                 onDaySelected: (selectedDay, focusedDay) {
//                   // as per the documentation
//                   if (!isSameDay(selectedCalendarDate, selectedDay)) {
//                     setState(() {
//                       selectedCalendarDate = selectedDay;
//                       _focusedCalendarDate = focusedDay;
//                     });
//                   }
//                 },
//               ),
//             ),
//             ..._listOfDayEvents(selectedCalendarDate!).map(
//               (myEvents) => ListTile(
//                 leading: const Icon(
//                   Icons.done,
//                   color: kprimarycolor,
//                 ),
//                 title: Padding(
//                   padding: const EdgeInsets.only(bottom: 8.0),
//                   child: Text('Event Title:   ${myEvents.eventTitle}'),
//                 ),
//                 subtitle: Text('Description:   ${myEvents.eventDescp}'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MyEvents {
//   final String eventTitle;
//   final String eventDescp;

//   MyEvents({required this.eventTitle, required this.eventDescp});

//   @override
//   String toString() => eventTitle;
// }
// import 'package:pregancy/constants.dart';
// import 'package:pregancy/screens/calenderevents.dart';
// import 'package:table_calendar/table_calendar.dart';

// import 'dialogtextfield.dart';

// class calender extends StatefulWidget {
//   static String calenderid = 'calender';

//   @override
//   State<calender> createState() => _calenderState();
// }

// class _calenderState extends State<calender> {
//   final EventTitleController = TextEditingController();
//   final EventDiscreptionController = TextEditingController();
//   Map<DateTime, List<calenderevents>>? mySelectedEvents;
//   CalendarFormat _calendarFormat = CalendarFormat.month;
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   DateTime kfirstDay = DateTime.utc(2010, 10, 16);
//   DateTime klastday = DateTime.utc(2080, 3, 14);
//   @override
//   void initState() {
//     _selectedDay = _focusedDay;
//     mySelectedEvents = {};
//     super.initState();
//   }

// // initstatte method to run the code  awl ma nd5ol al screen to add events to our calnder we made model for events calenderevents and use initstatte to add events to our map myselectedevents
//   @override
//   void dispose() {
//     EventTitleController.dispose();
//     EventDiscreptionController.dispose();
//     super.dispose();
//   }
//   // dispose method to run code w a7na 5rgen mn al screen

//   List<calenderevents> _listOfDayEvents(DateTime dateTime) {
//     return mySelectedEvents?[dateTime] ?? [];
//   }

//   _showAddEventDialog() async {
//     await showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//               title: const Text('New Event'),
//               content: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   dialogtextfield(
//                       controller: EventTitleController, hint: 'Enter Title'),
//                   const SizedBox(
//                     height: 20.0,
//                   ),
//                   dialogtextfield(
//                       controller: EventDiscreptionController,
//                       hint: 'Enter Description'),
//                 ],
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Cancel'),
//                 ),
//                 TextButton(
//                   onPressed: () {
//                     if (EventTitleController.text.isEmpty &&
//                         EventDiscreptionController.text.isEmpty) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text('Please enter title & description'),
//                           duration: Duration(seconds: 3),
//                         ),
//                       );
//                       //Navigator.pop(context);
//                       return;
//                     } else {
//                       setState(() {
//                         if (mySelectedEvents![_selectedDay] != null) {
//                           mySelectedEvents![_selectedDay]?.add(calenderevents(
//                               eventTitle: EventTitleController.text,
//                               eventDescp: EventDiscreptionController.text));
//                         } else {
//                           mySelectedEvents![_selectedDay!] = [
//                             calenderevents(
//                                 eventTitle: EventTitleController.text,
//                                 eventDescp: EventDiscreptionController.text)
//                           ];
//                         }
//                       });

//                       EventTitleController.clear();
//                       EventDiscreptionController.clear();

//                       Navigator.pop(context);
//                       return;
//                     }
//                   },
//                   child: const Text('Add'),
//                 ),
//               ],
//             ));

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {}, label: const Text('Add Event')),
//     body: TableCalendar(
//         firstDay: kfirstDay,
//         lastDay: klastday,
//         focusedDay: _focusedDay,
//         calendarFormat: _calendarFormat,
//         selectedDayPredicate: (day) {
//           return isSameDay(_selectedDay, day);
//           //  issameday Checks if two DateTime objects are the same day. Returns false if either of them is null.
//         },
//         onDaySelected: (selectedDay, focusedDay) {
//           if (!isSameDay(_selectedDay, selectedDay)) {
//             setState(() {
//               _selectedDay = selectedDay;
//               _focusedDay = focusedDay;
//             });
//           }

// _listOfDayEvents(_selectedDay!).map(
//   (myEvents) => ListTile(
//     leading: const Icon(
//       Icons.done,
//       color: kprimarycolor,
//     ),
//     title: Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Text('Event Title:   ${myEvents.eventTitle}'),
//     ),
//     subtitle: Text('Description:   ${myEvents.eventDescp}'),
//   ),
// );
//           }),
//     );
//   }
// }

// @override
// Widget build(BuildContext context) {
//   // TODO: implement build
//   throw UnimplementedError();
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:table_calendar/table_calendar.dart';

import '../constants.dart';
import '../cubit/calender_cubit/calender_cubit.dart';
import '../weidgetes/addeventextfieldt.dart';

class calendar extends StatefulWidget {
  // static String calendarid = 'calender';
  const calendar({Key? key}) : super(key: key);

  @override
  _calendarState createState() => _calendarState();
}

class _calendarState extends State<calendar> {
  final todaysDate = DateTime.now();
  var _focusedCalendarDate = DateTime.now();
  final _initialCalendarDate = DateTime(2000);
  final _lastCalendarDate = DateTime(2050);
  DateTime? selectedCalendarDate;
  final titleController = TextEditingController();
  final descpController = TextEditingController();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  late Map<DateTime, List<MyEvents>> mySelectedEvents;

  @override
  void initState() {
    selectedCalendarDate = _focusedCalendarDate;
    mySelectedEvents = {};
    super.initState();
  }

  @override
  void dispose() {
    titleController.dispose();
    descpController.dispose();
    super.dispose();
  }

  List<MyEvents> _listOfDayEvents(DateTime dateTime) {
    return mySelectedEvents[dateTime] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              margin: const EdgeInsets.all(8.0),
              elevation: 5.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
                side: BorderSide(color: kprimarycolor, width: 2.0),
              ),
              child: TableCalendar(
                focusedDay: _focusedCalendarDate,
                // today's date
                firstDay: _initialCalendarDate,
                // earliest possible date
                lastDay: _lastCalendarDate,
                // latest allowed date
                calendarFormat: _calendarFormat,
                // onFormatChanged: (format) {
                //   if (_calendarFormat != format) {
                //     setState(() {
                //       _calendarFormat = format;
                //     }

                //     );
                //   }
                // },
                // default view when displayed
                // default is Saturday & Sunday but can be set to any day.
                // instead of day number can be mentioned as well.
                weekendDays: const [DateTime.sunday, 6],
                // default is Sunday but can be changed according to locale
                startingDayOfWeek: StartingDayOfWeek.monday,
                // height between the day row and 1st date row, default is 16.0
                daysOfWeekHeight: 40.0,
                // height between the date rows, default is 52.0
                rowHeight: 60.0,
                // this property needs to be added if we want to show events
                eventLoader: _listOfDayEvents,
                // Calendar Header Styling

                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleTextStyle:
                      TextStyle(color: Colors.white, fontSize: 20.0),
                  decoration: BoxDecoration(
                      color: kprimarycolor,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10))),
                  // formatButtonTextStyle:
                  //     TextStyle(color: Colors.black, fontSize: 16.0),
                  // formatButtonDecoration: BoxDecoration(
                  //   color: Colors.white,
                  //   borderRadius: BorderRadius.all(
                  //     Radius.circular(5.0),
                  //   ),
                  // ),
                  leftChevronIcon: Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                    size: 28,
                  ),
                  rightChevronIcon: Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                // Calendar Days Styling
                daysOfWeekStyle: const DaysOfWeekStyle(
                  // Weekend days color (Sat,Sun)
                  weekendStyle: TextStyle(color: kprimarycolor),
                ),
                // Calendar Dates styling
                calendarStyle: const CalendarStyle(
                  // Weekend dates color (Sat & Sun Column)
                  weekendTextStyle: TextStyle(color: kprimarycolor),
                  // highlighted color for today
                  todayDecoration: BoxDecoration(
                    color: kprimarycolor,
                    shape: BoxShape.circle,
                  ),
                  // highlighted color for selected day
                  selectedDecoration: BoxDecoration(
                    color: kprimarycolor,
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: BoxDecoration(
                      color: kprimarycolor, shape: BoxShape.circle),
                ),
                selectedDayPredicate: (currentSelectedDate) {
                  // as per the documentation 'selectedDayPredicate' needs to determine
                  // current selected day
                  return (isSameDay(
                      selectedCalendarDate!, currentSelectedDate));
                },
                onDaySelected: (selectedDay, focusedDay) {
                  // as per the documentation
                  if (!isSameDay(selectedCalendarDate, selectedDay)) {
                    setState(() {
                      selectedCalendarDate = selectedDay;
                      _focusedCalendarDate = focusedDay;
                    });
                  }
                },
              ),
            ),
            ..._listOfDayEvents(selectedCalendarDate!).map(
              (myEvents) => ListTile(
                leading: const Icon(
                  Icons.done,
                  color: kprimarycolor,
                ),
                title: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text('Event Title:   ${myEvents.eventTitle}'),
                ),
                subtitle: Text('Description:   ${myEvents.eventDescp}'),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: kprimarycolor,
        onPressed: () => _showAddEventDialog(),
        label: const Text('Add Event'),
      ),
    );
  }

  _showAddEventDialog() async {
    await showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text(
                'New Event',
                style: TextStyle(color: kprimarycolor),
              ),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  addeventTextField(
                      controller: titleController, hint: 'Enter Title'),
                  const SizedBox(
                    height: 20.0,
                  ),
                  addeventTextField(
                      controller: descpController, hint: 'Enter Description'),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: kprimarycolor),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (titleController.text.isEmpty &&
                        descpController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter title & description'),
                          duration: Duration(seconds: 3),
                        ),
                      );
                      //Navigator.pop(context);
                      return;
                    } else {
                      setState(() {
                        BlocProvider.of<CalenderCubit>(context).addevent(
                            eventTitle: titleController.text,
                            eventDescp: descpController.text);
                        if (mySelectedEvents[selectedCalendarDate] != null) {
                          mySelectedEvents[selectedCalendarDate]?.add(MyEvents(
                              eventTitle: titleController.text,
                              eventDescp: descpController.text));
                        } else {
                          mySelectedEvents[selectedCalendarDate!] = [
                            MyEvents(
                                eventTitle: titleController.text,
                                eventDescp: descpController.text)
                          ];
                        }
                      });

                      titleController.clear();
                      descpController.clear();

                      Navigator.pop(context);
                      return;
                    }
                  },
                  child: const Text(
                    'Add',
                    style: TextStyle(color: kprimarycolor),
                  ),
                ),
              ],
            ));
  }
}

class MyEvents {
  final String eventTitle;
  final String eventDescp;

  MyEvents({required this.eventTitle, required this.eventDescp});

  @override
  String toString() => eventTitle;
}
