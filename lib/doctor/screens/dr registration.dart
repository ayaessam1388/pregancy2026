import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pregancydoctor/weidgetes/subtitleofpregancyform.dart';

import '../weidgetes/alert.dart';
import 'dr_appointments.dart';

class doctor_registration extends StatefulWidget {
  const doctor_registration({Key? key}) : super(key: key);
  static String regidd = 'reg';

  @override
  State<doctor_registration> createState() => _doctor_registrationState();
}

class _doctor_registrationState extends State<doctor_registration> {
  GlobalKey<FormState> formkey = GlobalKey();
  CollectionReference registrationref = FirebaseFirestore.instance.collection("doctor registration");
  addDrRegistration(context) async {
    var formdata = formkey.currentState;

    if (formdata!.validate()) {
      showLoading(context);
      formdata.save();

      await registrationref.add({
        "University": University, "Graduation Year": year_Graduation,"Clinic Location":location,"Ticket Price":price,
        "userid": FirebaseAuth.instance.currentUser?.uid
      }).then((value) {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>doctor_appointments()));
      }).catchError((e) {
        print("$e");
      });;
    }
  }
  var University,year_Graduation,location, price, duration;

  String dropdownValue='Saturday';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(' Doctor Registration Form '),
        backgroundColor: Color(0xFFE57A7A),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                Subtitleofpregnacyform(title: 'Personal Information' ),

                SizedBox(
                  height: 15,
                ),
                TextFormField(
                  onSaved: (val) {
                    University = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'field required';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.cast_for_education),
                      hintText: "Univercity",
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1))),
                ),
                TextFormField(
                  onSaved: (val) {
                    year_Graduation = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'field required';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.cast_for_education),
                      hintText: "Year of Graduation",
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1))),
                ),
                TextFormField(
                  onSaved: (val) {
                    location = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'field required';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                      hintText: "loaction of clinic ",
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1))),
                ),
                TextFormField(
                  onSaved: (val) {
                    price = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'field required';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.price_change),
                      hintText:  "Your Booking Ticket Price",
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1))),
                ),
                TextFormField(
                  onSaved: (val) {
                    price = val;
                  },
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'field required';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.cast_for_education),
                      hintText:  "Your Booking Ticket Price",
                      border: OutlineInputBorder(
                          borderSide: BorderSide(width: 1))
                  ),

                ),
          //       DropdownButton<String>(
          //         isExpanded: true,
          //         value: dropdownValue,
          //         items:<String> ['Saturday','Sunday','Monday','Tuesday','Wednesday','Thursday','Friday'].map<DropdownMenuItem<String>>(
          //             (String value){
          //               return DropdownMenuItem<String>(
          //                   value: value,
          //                   child: Text(
          //                     value
          //                   ),
          //               );
          //
          //             }).toList(),
          //           onChanged: (String? newValue){
          //           if(newValue!=dropdownValue|| newValue==dropdownValue){
          //             Navigator.push(context, MaterialPageRoute(builder: (context)=>doctor_appointments()));
          //           }
          //           setState(() {
          //             dropdownValue=newValue!;
          //           });
          // },
          //         ),
                MaterialButton(
                  child: Text('Submit'),
                    textColor: Colors.white,
                    color: Color(0xFFE57A7A),


                    onPressed: (){
                      addDrRegistration(context);
                    //Navigator.push(context, MaterialPageRoute(builder: (context)=>doctor_appointments()));
                    })


              ],
            ),
          ),
        ),
      ),
    );
  }
}
