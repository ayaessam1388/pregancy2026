import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_ml_model_downloader/firebase_ml_model_downloader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/doctor2/cubit/predectionpatientbynurse%20_cubit/predectionpatientbynurse_cubit.dart';
import 'package:pregancy/doctor2/screens/predectiondoctorbynurse.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../../doctor/weidgetes/custom_button.dart';
import '../../doctor/weidgetes/predectionpatientbydoctor.dart';
import '../constant.dart';

class predectionpatientbynurse extends StatefulWidget {
  static String predectionpatientbynurseid = 'predectionpatientbynurse';

  @override
  State<predectionpatientbynurse> createState() =>
      _predectionpatientbynurseState();
}

class _predectionpatientbynurseState extends State<predectionpatientbynurse> {
  GlobalKey<FormState> formkey = GlobalKey();
  TextEditingController Age = TextEditingController();
  TextEditingController SysBp = TextEditingController();
  TextEditingController DiaBp = TextEditingController();
  TextEditingController BloodSugar = TextEditingController();
  TextEditingController BodyTemperature = TextEditingController();
  TextEditingController HeartRate = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  FocusNode age = FocusNode();
  FocusNode sysBp = FocusNode();
  FocusNode diaBp = FocusNode();
  FocusNode bloodSugar = FocusNode();
  FocusNode bodyTemperature = FocusNode();
  FocusNode heartRate = FocusNode();
  FocusNode Name = FocusNode();
  FocusNode Email = FocusNode();

  // Null until the model has been downloaded and loaded.
  Interpreter? _interpreter;
  bool _isLoading = false;

  // MaternalRiskV2 output order (same order used in training): [high, low, mid]
  static const List<String> _labels = ['High risk', 'Low risk', 'Medium risk'];
  static const List<IconData> _icons = [
    Icons.warning_amber_rounded,
    Icons.check_circle_rounded,
    Icons.info_rounded,
  ];
  static const List<Color> _colors = [
    Color(0xFFD32F2F), // high
    Color(0xFF2E7D32), // low
    Color(0xFFEF6C00), // medium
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
        "MaternalRiskV2",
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
      debugPrint('MATERNAL_MODEL_LOAD_ERROR: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'predection'.tr(),
        ),
        backgroundColor: kprimarycolor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Form(
              key: formkey,
              child: Column(children: [
                if (_isLoading) ...[
                  const LinearProgressIndicator(),
                  const SizedBox(height: 16),
                ],
                predectionpatientbydoctororpatientweidget(
                    name: name,
                    email: email,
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
                        _onPredictPressed();
                      } else {
                        if (Age.text.isEmpty) {
                          age.requestFocus();
                        } else if (email.text.isEmpty) {
                          Email.requestFocus();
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
                        } else if (name.text.isEmpty) {
                          Name.requestFocus();
                        }
                      }
                    },
                    text: 'predict'.tr()),
              ])),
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
    SysBp.clear();
    DiaBp.clear();
    BloodSugar.clear();
    BodyTemperature.clear();
    HeartRate.clear();
    name.clear();
    email.clear();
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

    final age = double.tryParse(Age.text.trim());
    final sys = double.tryParse(SysBp.text.trim());
    final dia = double.tryParse(DiaBp.text.trim());
    var sugar = double.tryParse(BloodSugar.text.trim());
    var temp = double.tryParse(BodyTemperature.text.trim());
    final hr = double.tryParse(HeartRate.text.trim());

    if (age == null ||
        sys == null ||
        dia == null ||
        sugar == null ||
        temp == null ||
        hr == null) {
      _showMessage('Please enter valid numbers in all fields.');
      return;
    }

    // The model was trained with temperature in Celsius and blood sugar in
    // mmol/L. If Fahrenheit or mg/dL was typed, convert automatically.
    if (temp > 50) temp = (temp - 32) * 5 / 9; // Fahrenheit -> Celsius
    if (sugar > 40) sugar = sugar / 18.0; // mg/dL -> mmol/L

    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    try {
      // Input order must match training:
      // Age, SystolicBP, DiastolicBP, BS, BodyTemp(C), HeartRate
      final input = [
        [age, sys, dia, sugar, temp, hr]
      ];
      final output = List.generate(1, (_) => List<double>.filled(3, 0.0));
      interpreter.run(input, output);

      final scores = output[0]; // [high, low, mid]
      debugPrint('MATERNAL_INPUT: ${input[0]}');
      debugPrint('MATERNAL_SCORES: $scores');

      var best = 0;
      for (var i = 1; i < scores.length; i++) {
        if (scores[i] > scores[best]) best = i;
      }
      final label = _labels[best];

      // Save the form together with the result so it can be shown later
      // in the history. (Requires the `prediction` parameter in the cubit.)
      await BlocProvider.of<PredectionpatientbynurseCubit>(context)
          .predictionform(
              email: email.text,
              Age: Age.text,
              SysBp: SysBp.text,
              DiaBp: DiaBp.text,
              BloodSugar: BloodSugar.text,
              BodyTemperature: BodyTemperature.text,
              HeartRate: HeartRate.text,
              name: name.text,
              prediction: label);

      // Empty the fields so they are clean if the user comes back.
      _clearFields();

      if (!mounted) return;
      setState(() => _isLoading = false);
      await _showResultDialog(best);

      if (!mounted) return;
      Navigator.pushNamed(
          context, predectiondoctorbynurse.predectiondoctorbynurseid);
    } catch (error, stackTrace) {
      debugPrint('MATERNAL_PREDICTION_ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);
      _showMessage('Could not run the model.');
    } finally {
      if (mounted && _isLoading) setState(() => _isLoading = false);
    }
  }
}