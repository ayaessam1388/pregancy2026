// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:pregancydoctor/constants.dart';
// import 'package:pregancydoctor/cubit/addpatient_cubit/addpatient_cubit.dart';
// import 'package:pregancydoctor/weidgetes/custom_text_field.dart';

// class patients extends StatefulWidget {
//   static String patientsid = 'patient';
//   const patients({Key? key}) : super(key: key);

//   @override
//   State<patients> createState() => _patientsState();
// }

// class _patientsState extends State<patients> {
//   TextEditingController patientname = TextEditingController();
//   TextEditingController patientid = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Patients'),
//         backgroundColor: kprimarycolor,
//       ),
//       floatingActionButton: Padding(
//         padding: const EdgeInsets.all(70),
//         child: FloatingActionButton(
//           backgroundColor: kprimarycolor,
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             showDialog(
//                 context: context,
//                 builder: (BuildContext context) {
//                   return AlertDialog(
//                     title: Text('Add Patient'),
//                     content: Form(
//                       child: Column(
//                         children: [
//                           // TextFormField(
//                           //   decoration:
//                           //       InputDecoration(hintText: 'Patient Name'),
//                           // ),
//                           // TextFormField(
//                           //   decoration: InputDecoration(hintText: 'Patient ID'),
//                           // ),

//                           Padding(
//                             padding: const EdgeInsets.only(top: 50),
//                             child: MaterialButton(
//                                 elevation: 5.0,
//                                 color: kprimarycolor,
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 20, horizontal: 80),
//                                 child: Text(
//                                   'add',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 shape: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(50)),
//                                 onPressed: () {
//                                   BlocProvider.of<AddpatientCubit>(context)
//                                       .addpatients(
//                                           patientname: patientname.text,
//                                           patientid: patientid.text);
//                                 }),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 });
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancydoctor/constants.dart';
import 'package:pregancydoctor/cubit/addpatient_cubit/addpatient_cubit.dart';
import 'package:pregancydoctor/housescrrens/partientrecord.dart';

import 'package:pregancydoctor/models/addpatient.dart';

import '../weidgetes/addpatientbutton.dart';
import '../weidgetes/custom_text_field.dart';
import '../weidgetes/patientdata.dart';
import '../weidgetes/patientpagehead.dart';

class patients extends StatefulWidget {
  static String patientsid = 'patient';
  const patients({Key? key}) : super(key: key);

  @override
  State<patients> createState() => _patientsState();
}

class _patientsState extends State<patients> {
  TextEditingController patientname = TextEditingController();
  TextEditingController patientid = TextEditingController();
  List<addpatient> patientlist = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Patients'),
          backgroundColor: kprimarycolor,
        ),
        body: Column(children: [
          // patientheadoage(),
          BlocBuilder<AddpatientCubit, AddpatientState>(
              builder: (context, state) {
            if (state is Addpatientsucess) {
              return Expanded(
                child: ListView.builder(
                    itemCount: state.addpatients!.length,
                    itemBuilder: (context, index) {
                      return patientdata(
                          // patientid: state.addpatients![index].patientid!,
                          // patientname: state.addpatients![index].patientname!,
                          // id: state.addpatients![index].id!,
                          );
                    }),
              );
            } else {
              return CircularProgressIndicator();
            }
          }),
          // Stack(children: [
          //   Align(
          //       alignment: Alignment.bottomRight,
          //       child: Padding(
          //         padding: const EdgeInsets.all(33),
          //         child: addpatientbutton(),
          //       ))
          // ])
        ]));

//       );
//       floatingActionButton: Padding(
//         padding: const EdgeInsets.all(70),
//         child: FloatingActionButton(
//           backgroundColor: Color(0xFFE57A7A),
//           child: Icon(
//             Icons.add,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             showDialog(
//                 context: context,
//                 builder: (BuildContext context) {
//                   return AlertDialog(
//                     title: Text('Add Patient'),
//                     content: Form(
//                       child: Column(
//                         children: [
//                           TextFormField(
//                             decoration:
//                                 InputDecoration(hintText: 'Patient Name'),
//                           ),
//                           TextFormField(
//                             decoration: InputDecoration(hintText: 'Patient ID'),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(top: 50),
//                             child: MaterialButton(
//                                 elevation: 5.0,
//                                 color: Color(0xFFE57A7A),
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 20, horizontal: 80),
//                                 child: Text(
//                                   'add',
//                                   style: TextStyle(
//                                       color: Color(0xFFEFEFEF),
//                                       fontWeight: FontWeight.bold,
//                                       fontFamily: 'Lemon'),
//                                 ),
//                                 shape: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(50)),
//                                 onPressed: () {}),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 });
//           },
//         ),
//       ),

//     );
//   }
// }
  }
}
