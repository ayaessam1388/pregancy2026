import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_ml_model_downloader/firebase_ml_model_downloader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/doctor2/navigationscreen/LayoutNurse.dart';
import '../cubit/predectiondoctorbynurse_cubit/predectiondoctorbynurse_cubit.dart';
import 'package:pregancy/doctor/weidgetes/custom_button.dart';
import 'package:pregancy/doctor/weidgetes/predectiondoctor.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../constant.dart';

class predectiondoctorbynurse extends StatefulWidget {
  static String predectiondoctorbynurseid = 'predectiondoctorbynurse';

  const predectiondoctorbynurse({super.key});

  @override
  State<predectiondoctorbynurse> createState() => _predectiondoctorbynurseState();
}

class _predectiondoctorbynurseState extends State<predectiondoctorbynurse> {
  GlobalKey<FormState> formkey = GlobalKey();
  TextEditingController Age = TextEditingController();
  TextEditingController email = TextEditingController();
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

  FocusNode age = FocusNode();
  FocusNode Email = FocusNode();
  FocusNode famHisto = FocusNode();
  FocusNode chronicHtn = FocusNode();
  FocusNode chronicDiabetes = FocusNode();
  FocusNode bMI = FocusNode();
  FocusNode sysBp = FocusNode();
  FocusNode diaBp = FocusNode();
  FocusNode hb = FocusNode();
  FocusNode hematocrit = FocusNode();
  FocusNode mCH = FocusNode();
  FocusNode mCHC = FocusNode();
  FocusNode mCV = FocusNode();
  FocusNode platelet = FocusNode();
  FocusNode serumCreatinine = FocusNode();
  FocusNode hDL = FocusNode();

  // Null until the model has been downloaded and loaded.
  Interpreter? _interpreter;
  bool _isLoading = false;

  // EarlyDetectionV2 output order (same order used in training):
  // [other, diabetes, preeclampsia, anemia]
  static const List<String> _labels = [
    'Other risk',
    'Diabetes risk',
    'Pre-eclampsia risk',
    'Anemia risk',
  ];
  static const List<IconData> _icons = [
    Icons.info_rounded,
    Icons.bloodtype_rounded,
    Icons.warning_amber_rounded,
    Icons.water_drop_rounded,
  ];
  static const List<Color> _colors = [
    Color(0xFF546E7A), // other
    Color(0xFFEF6C00), // diabetes
    Color(0xFFD32F2F), // pre-eclampsia
    Color(0xFF8E24AA), // anemia
  ];

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  Future<void> _loadModel() async {
    try {
      final customModel = await FirebaseModelDownloader.instance.getModel(
        "EarlyDetectionV2",
        FirebaseModelDownloadType.localModel,
        FirebaseModelDownloadConditions(
          iosAllowsCellularAccess: true,
          iosAllowsBackgroundDownloading: false,
          androidChargingRequired: false,
          androidWifiRequired: false,
          androidDeviceIdleRequired: false,
        ),
      );
      final interpreter = Interpreter.fromFile(customModel.file);
      if (!mounted) {
        interpreter.close();
        return;
      }
      _interpreter = interpreter;
    } catch (error) {
      debugPrint('EARLY_MODEL_LOAD_ERROR: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('predection'.tr()),
        backgroundColor: kprimarycolor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                if (_isLoading) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: 16),
                ],
                predectiondoctorweidget(
                  Age: Age,
                  email: email,
                  FamHisto: FamHisto,
                  ChronicHtn: ChronicHtn,
                  ChronicDiabetes: ChronicDiabetes,
                  BMI: BMI,
                  SysBp: SysBp,
                  DiaBp: DiaBp,
                  Hb: Hb,
                  Hematocrit: Hematocrit,
                  MCH: MCH,
                  MCHC: MCHC,
                  MCV: MCV,
                  Platelet: Platelet,
                  SerumCreatinine: SerumCreatinine,
                  HDL: HDL,
                  age: age,
                  Email: Email,
                  famHisto: famHisto,
                  chronicHtn: chronicHtn,
                  chronicDiabetes: chronicDiabetes,
                  bMI: bMI,
                  sysBp: sysBp,
                  diaBp: diaBp,
                  hb: hb,
                  hematocrit: hematocrit,
                  mCH: mCH,
                  mCHC: mCHC,
                  mCV: mCV,
                  platelet: platelet,
                  serumCreatinine: serumCreatinine,
                  hDL: hDL,
                ),
                custoumbutton(
                    onTap: () {
                      if (formkey.currentState!.validate()) {
                        _onPredictPressed();
                      } else {
                        if (Age.text.isEmpty) {
                          age.requestFocus();
                        } else if (FamHisto.text.isEmpty) {
                          famHisto.requestFocus();
                        } else if (ChronicHtn.text.isEmpty) {
                          chronicHtn.requestFocus();
                        } else if (ChronicDiabetes.text.isEmpty) {
                          chronicDiabetes.requestFocus();
                        } else if (BMI.text.isEmpty) {
                          bMI.requestFocus();
                        } else if (SysBp.text.isEmpty) {
                          sysBp.requestFocus();
                        } else if (DiaBp.text.isEmpty) {
                          diaBp.requestFocus();
                        } else if (Hb.text.isEmpty) {
                          hb.requestFocus();
                        } else if (Hematocrit.text.isEmpty) {
                          hematocrit.requestFocus();
                        } else if (MCH.text.isEmpty) {
                          mCH.requestFocus();
                        } else if (MCHC.text.isEmpty) {
                          mCHC.requestFocus();
                        } else if (MCV.text.isEmpty) {
                          mCV.requestFocus();
                        } else if (Platelet.text.isEmpty) {
                          platelet.requestFocus();
                        } else if (SerumCreatinine.text.isEmpty) {
                          serumCreatinine.requestFocus();
                        } else if (HDL.text.isEmpty) {
                          hDL.requestFocus();
                        } else if (email.text.isEmpty) {
                          Email.requestFocus();
                        }
                      }
                    },
                    text: 'predict'.tr())
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _clearFields() {
    Age.clear();
    email.clear();
    FamHisto.clear();
    ChronicHtn.clear();
    ChronicDiabetes.clear();
    BMI.clear();
    SysBp.clear();
    DiaBp.clear();
    Hb.clear();
    Hematocrit.clear();
    MCH.clear();
    MCHC.clear();
    MCV.clear();
    Platelet.clear();
    SerumCreatinine.clear();
    HDL.clear();
    formkey.currentState?.reset();
  }

  Future<void> _showResultDialog(int index) {
    final color = _colors[index];
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.fromLTRB(24, 28, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: color.withAlpha(30),
              child: Icon(_icons[index], size: 42, color: color),
            ),
            const SizedBox(height: 18),
            Text(
              'Prediction Result',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 6),
            Text(
              _labels[index],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Estimate only. Please consult a doctor.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _onPredictPressed() async {
    if (_isLoading) return;

    final interpreter = _interpreter;
    if (interpreter == null) {
      _showMessage('The model is still loading. Please try again in a moment.');
      return;
    }

    // Input order must match training exactly:
    // Age, FamHisto, ChronicHtn, ChronicDiabetes, BMI, SysBp, DiaBp, Hb,
    // Hematocrit, MCH, MCHC, MCV, Platelet, SerumCreatinine, HDL
    final parsed = <double?>[
      double.tryParse(Age.text.trim()),
      double.tryParse(FamHisto.text.trim()),
      double.tryParse(ChronicHtn.text.trim()),
      double.tryParse(ChronicDiabetes.text.trim()),
      double.tryParse(BMI.text.trim()),
      double.tryParse(SysBp.text.trim()),
      double.tryParse(DiaBp.text.trim()),
      double.tryParse(Hb.text.trim()),
      double.tryParse(Hematocrit.text.trim()),
      double.tryParse(MCH.text.trim()),
      double.tryParse(MCHC.text.trim()),
      double.tryParse(MCV.text.trim()),
      double.tryParse(Platelet.text.trim()),
      double.tryParse(SerumCreatinine.text.trim()),
      double.tryParse(HDL.text.trim()),
    ];
    if (parsed.any((v) => v == null)) {
      _showMessage('Please enter valid numbers in all fields.');
      return;
    }
    final values = parsed.map((v) => v!).toList();

    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    try {
      final input = [values];
      final output = List.generate(1, (_) => List<double>.filled(4, 0.0));
      interpreter.run(input, output);

      final scores = output[0]; // [other, diabetes, preeclampsia, anemia]
      debugPrint('EARLY_INPUT: $values');
      debugPrint('EARLY_SCORES: $scores');

      var best = 0;
      for (var i = 1; i < scores.length; i++) {
        if (scores[i] > scores[best]) best = i;
      }
      final label = _labels[best];

      // Save the form together with the result so it can be shown later
      // in the history.
      await BlocProvider.of<PredectiondoctorbynurseCubit>(context).predictionform(
          Age: Age.text,
          email: email.text,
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
          prediction: label);

      // Empty the fields so they are clean if the user comes back.
      _clearFields();

      if (!mounted) return;
      setState(() => _isLoading = false);
      await _showResultDialog(best);

      if (!mounted) return;
      Navigator.pushNamed(context, LayOutNurse.homenursepageid);
    } catch (error, stackTrace) {
      debugPrint('EARLY_PREDICTION_ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);
      _showMessage('Could not run the model.');
    } finally {
      if (mounted && _isLoading) setState(() => _isLoading = false);
    }
  }
}