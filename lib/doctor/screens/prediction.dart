import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancydoctor/cubit/prediction_doctor_cubit/predictionDoctor_cubit.dart';
import '../weidgetes/custombutton.dart';

class predection extends StatefulWidget {
  static String predectionid = 'predection';

  @override
  State<predection> createState() => _predectionState();
}

class _predectionState extends State<predection> {
  GlobalKey<FormState> formkey = GlobalKey();
  TextEditingController Age = TextEditingController();
  TextEditingController FamHisto = TextEditingController();
  TextEditingController ChronicHtn = TextEditingController();
  TextEditingController ChronicDiabetes = TextEditingController();
  TextEditingController BMI = TextEditingController();
  TextEditingController SysBp = TextEditingController();
  TextEditingController DiaBp = TextEditingController();
  TextEditingController Hb = TextEditingController();
  TextEditingController Hematocrit = TextEditingController();
  TextEditingController MCH = TextEditingController();
  TextEditingController MCHC = TextEditingController();
  TextEditingController MCV = TextEditingController();
  TextEditingController Platelet = TextEditingController();
  TextEditingController SerumCreatinine = TextEditingController();
  TextEditingController HDL = TextEditingController();
  TextEditingController OGTT = TextEditingController();
  TextEditingController BloodSugar = TextEditingController();
  TextEditingController BodyTemperature = TextEditingController();
  TextEditingController HeartRate = TextEditingController();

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
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Age',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'field must not be empty';
                              } else if (int.parse(Age.text) < 20 ||
                                  int.parse(Age.text) > 50) {
                                return 'please enter age between 20 and 50';
                              }
                            },
                            controller: Age,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Fam histo',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'field must not be empty';
                              }
                            },
                            controller: FamHisto,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'chronic Htn',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'field must not be empty';
                              }
                            },
                            controller: ChronicHtn,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'chronic diabetes',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
    keyboardType: TextInputType.number,
    validator: (value)
    {
    if(value!.isEmpty)
    {
    return 'field must not be empty';
    }},
                            controller: ChronicDiabetes,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'BMI',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
    keyboardType: TextInputType.number,
    validator: (value)
    {
    if(value!.isEmpty)
    {
    return 'field must not be empty';
    }},
                            controller: BMI,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Sys BP',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
    keyboardType: TextInputType.number,
    validator: (value)
    {
    if(value!.isEmpty)
    {
    return 'field must not be empty';
    }},
                            controller: SysBp,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Dia BP',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            controller: DiaBp,
    keyboardType: TextInputType.number,
    validator: (value)
    {
    if(value!.isEmpty)
    {
    return 'field must not be empty';
    }},
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Hb',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
    keyboardType: TextInputType.number,
    validator: (value)
    {
    if(value!.isEmpty)
    {
    return 'field must not be empty';
    }},
                            controller: Hb,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Hematocrit',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: Hematocrit,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'MCH',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: MCH,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'MCHC',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: MCHC,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'MCV',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: MCV,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Platelet',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: Platelet,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'HDL',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: HDL,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'OGTT',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: OGTT,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Blood Sugar',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: BloodSugar,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Body temperature',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: BodyTemperature,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 30,
                  width: 400,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Heart Rate',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(
                        flex: 3,
                      ),
                      SizedBox(
                        height: 50,
                        width: 200,
                        child: Container(
                          color: Colors.grey[400],
                          height: 10,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            validator: (value)
                            {
                              if(value!.isEmpty)
                              {
                                return 'field must not be empty';
                              }},
                            controller: HeartRate,
                            style: TextStyle(
                              fontSize: 15.0,
                              color: Colors.black,
                            ),
                            //maxLength: 2,
                            //keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                custoumbutton(
                    onTap: () {
                      if (formkey.currentState!.validate()) {
                        BlocProvider.of<PredictionDoctorCubit>(context)
                            .predictionform(
                                Age: Age.text,
                                FamHisto: FamHisto.text,
                                ChronicHtn: ChronicHtn.text,
                                ChronicDiabetes: ChronicDiabetes.text,
                                BMI: BMI.text,
                                SysBp: SysBp.text,
                                DiaBp: DiaBp.text,
                                Hb: Hb.text,
                                Hematocrit: Hematocrit.text,
                                MCH: MCH.text,
                                MCHC: MCHC.text,
                                MCV: MCV.text,
                                Platelet: Platelet.text,
                                SerumCreatinine: SerumCreatinine.text,
                                HDL: HDL.text,
                                OGTT: OGTT.text,
                                BloodSugar: BloodSugar.text,
                                BodyTemperature: BodyTemperature.text,
                                HeartRate: HeartRate.text);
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
