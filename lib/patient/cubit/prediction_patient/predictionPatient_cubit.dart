import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import '../../constants.dart';

part  'predictionPatient_state.dart';



class predictionPatientCubit extends Cubit<predictionPatientState> {
  predictionPatientCubit() : super(predictionPatientInitial());
  CollectionReference predictionPatient =
  FirebaseFirestore.instance.collection(kpredictionPatientcollection);
  void predictionform(
      {
        required String? Age,
        required String? SysBp,
        required String? DiaBp,
        required String? BloodSugar,
        required String? BodyTemperature,
        required String? HeartRate}) {
    predictionPatient.add({
      'Age': Age,
      'SysBp': SysBp,
      'DiaBp': DiaBp,
      'BloodSugar': BloodSugar,
      'BodyTemperature': BodyTemperature,
      'HeartRate': HeartRate,
    });
  }
}
// @immutable
// class PredictionPatientState {
// }
//
// class PredictionPatientInitial extends PredictionPatientState{
// }
