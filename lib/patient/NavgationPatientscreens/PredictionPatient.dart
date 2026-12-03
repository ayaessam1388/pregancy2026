import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/doctor/weidgetes/predectionpatientbydoctor.dart';
import 'package:pregancy/patient/cubit/cubit/predection_patient_cubit.dart';

import '../../doctor/constants.dart';
import '../../doctor/weidgetes/custom_button.dart';
import '../../doctor/weidgetes/custombutton.dart';

class predectionPatient extends StatefulWidget {
  static String predectionPatientid = 'predectionPatient';

  @override
  State<predectionPatient> createState() => _predectionPatientState();
}

class _predectionPatientState extends State<predectionPatient> {
  GlobalKey<FormState> formkey = GlobalKey();
  TextEditingController Age = TextEditingController();
  TextEditingController SysBp = TextEditingController();
  TextEditingController DiaBp = TextEditingController();
  TextEditingController BloodSugar = TextEditingController();
  TextEditingController BodyTemperature = TextEditingController();
  TextEditingController HeartRate = TextEditingController();
  FocusNode age = FocusNode();
  FocusNode sysBp = FocusNode();
  FocusNode diaBp = FocusNode();
  FocusNode bloodSugar = FocusNode();
  FocusNode bodyTemperature = FocusNode();
  FocusNode heartRate = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                predectionpatientbydoctororpatientweidget(
                    Age: Age,
                    BloodSugar: BloodSugar,
                    BodyTemperature: BodyTemperature,
                    DiaBp: DiaBp,
                    HeartRate: HeartRate,
                    SysBp: SysBp,
                    age: age,
                    sysBp: sysBp,
                    diaBp: diaBp,
                    bloodSugar: bloodSugar,
                    bodyTemperature: bodyTemperature,
                    heartRate: heartRate),
                custoumbutton(
                    onTap: () {
                      if (formkey.currentState!.validate()) {
                        BlocProvider.of<PredectionPatientCubit>(context)
                            .predictionform(
                                Age: Age.text,
                                SysBp: SysBp.text,
                                DiaBp: DiaBp.text,
                                BloodSugar: BloodSugar.text,
                                BodyTemperature: BodyTemperature.text,
                                HeartRate: HeartRate.text);
                        showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              // var prediction = FirebaseFirestore.instance
                              //     .collection('doctor_reservations')
                              //     .where("prediction")
                              //     .snapshots();
                              return AlertDialog(
                                title: Text("Success"),
                                content:
                                    Text('predection at low risk for anemia'),
                              );
                            });
                      } else {
                        if (Age.text.isEmpty) {
                          age.requestFocus();
                        } else if (SysBp.text.isEmpty) {
                          sysBp.requestFocus();
                        } else if (DiaBp.text.isEmpty) {
                          diaBp.requestFocus();
                        } else if (BloodSugar.text.isEmpty) {
                          bloodSugar.requestFocus();
                        } else if (BodyTemperature.text.isEmpty) {
                          bodyTemperature.requestFocus();
                        } else if (HeartRate.text.isEmpty) {
                          heartRate.requestFocus();
                        }
                      }
                    },
                    text: 'predict')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
