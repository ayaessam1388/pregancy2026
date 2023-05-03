import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/cubit/calender_cubit/calender_cubit.dart';
import 'package:pregancy/cubit/kickcounter_cubit/kickcounter_cubit.dart';
import 'package:pregancy/housescrrens/addnotes.dart';
import 'package:pregancy/housescrrens/anemiahighrisk.dart';
import 'package:pregancy/housescrrens/anemialowrisk.dart';
import 'package:pregancy/housescrrens/diabiteshighrisk.dart';
import 'package:pregancy/housescrrens/diabiteslowrisk.dart';
import 'package:pregancy/housescrrens/preeclamcyahighrisk.dart';
import 'package:pregancy/housescrrens/preeclamcylowrisk.dart';

import 'package:pregancy/screens/gyms.dart';
import 'package:pregancy/screens/home_page.dart';
import 'package:pregancy/screens/hospitalis.dart';
import 'package:pregancy/screens/pharmices.dart';
import 'package:pregancy/screens/pregancyform.dart';
import 'cubit/navgation_cubit/navgation_cubit/navgation_cubit.dart';
import '../housescrrens/guide.dart';
import '../housescrrens/analysis.dart';
import '../housescrrens/house.dart';
import '../housescrrens/kickcounter.dart';
import '../housescrrens/notes.dart';
import '../housescrrens/qusetions.dart';
import '../housescrrens/reservations.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(pregancy());
}

class pregancy extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => kickcouter(),
        ),
        BlocProvider(create: (context) => CalenderCubit()),
        BlocProvider(
          create: (context) => NavgationCubit(),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('en', ''),

        // onGenerateTitle: (context) => AppLocalizations.of(context)!.home,
        routes: {
          homepage.homeid: (context) => homepage(),
          guide.guideid: (context) => guide(),
          analysis.analysisid: (context) => analysis(),
          kickcounter.kickcounterid: (context) => kickcounter(),
          notes.notesid: (context) => notes(),
          qusetions.qusetionsid: (context) => qusetions(),
          reservations.reservationsid: (context) => reservations(),
          addnotes.addnotesid: (context) => addnotes(),
          gyms.gymsid: (context) => gyms(),
          pharmicies.pharmiciesid: (context) => pharmicies(),
          hospitalis.hospitalisid: (context) => hospitalis(),
          anemialowrisk.anemialowriskid: (context) => anemialowrisk(),
          preelcamcyalowrisk.preelcamcyalowriskid: (context) =>
              preelcamcyalowrisk(),
          diabiteslowrisk.diabiteslowriskid: (context) => diabiteslowrisk(),
          anemiahighrisk.anemiahighriskid: (context) => anemiahighrisk(),
          preelcamcyahighrisk.preelcamcyahighriskid: (context) =>
              preelcamcyahighrisk(),
          diabiteshighrisk.diabiteshighriskid: (context) => diabiteshighrisk(),
          pregancyform.pregancyformid: (context) => pregancyform(),
        },
        initialRoute: homepage.homeid,
      ),
    );
  }
}
