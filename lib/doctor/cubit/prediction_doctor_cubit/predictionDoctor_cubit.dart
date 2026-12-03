import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:pregancydoctor/constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
part 'predictionDoctor_state.dart';

class PredictionDoctorCubit extends Cubit<PredictionDoctorState> {
  PredictionDoctorCubit() : super(PredictionDoctorInitial());
  CollectionReference predictionDoctor =
  FirebaseFirestore.instance.collection(kpredictionDoctorcollection);
  void predictionform(
      {
        required String? Age,
        required String? FamHisto,
        required String? ChronicHtn,
        required String? ChronicDiabetes,
        required String? BMI,
        required String? SysBp,
        required String? DiaBp,
        required String? Hb,
        required String? Hematocrit,
        required String? MCH,
        required String? MCHC,
        required String? MCV,
        required String? Platelet,
        required String? SerumCreatinine,
        required String? HDL,
        required String? OGTT,
        required String? BloodSugar,
        required String? BodyTemperature,
        required String? HeartRate}) {
    predictionDoctor.add({
      'Age': Age,
      'FamHisto': FamHisto,
      'ChronicHtn': ChronicHtn,
      'ChronicDiabetes': ChronicDiabetes,
      'BMI': BMI,
      'SysBp': SysBp,
      'DiaBp': DiaBp,
      'Hb': Hb,
      'Hematocrit': Hematocrit,
      'MCH': MCH,
      'MCHC': MCHC,
      'MCV': MCV,
      'Platelet': Platelet,
      'SerumCreatinine': SerumCreatinine,
      'HDL': HDL,
      'OGTT': OGTT,
      'BloodSugar':BloodSugar,
      'BodyTemperature': BodyTemperature,
      'HeartRate': HeartRate,
    });
  }
}
