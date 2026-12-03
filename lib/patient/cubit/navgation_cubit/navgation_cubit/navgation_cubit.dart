import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import 'package:pregancy/patient/screens/calander.dart';
import 'package:pregancy/patient/housescrrens/house.dart';
import 'package:pregancy/patient/screens/PredictionPatient.dart';

import 'package:pregancy/screens/pregancyform.dart';
import 'package:pregancy/patient/screens/profile.dart';
import 'package:pregancy/screens/recomendation.dart';

import '../../../constants.dart';

part 'navgation_state.dart';

class NavgationCubit extends Cubit<NavgationState> {
  NavgationCubit() : super(NavgationInitial());

  int currentindex = 0;

  List<BottomNavigationBarItem> ITEMS = [
    BottomNavigationBarItem(
        label: 'Home', icon: Icon(Icons.home, color: kprimarycolor)),
    BottomNavigationBarItem(
      label: 'Calender',
      icon: Icon(Icons.calendar_view_day_rounded, color: kprimarycolor),
      backgroundColor: Colors.black,
    ),
    BottomNavigationBarItem(
      label: 'Predection',
      icon: Icon(Icons.warning, color: kprimarycolor),
    ),
    BottomNavigationBarItem(
      label: 'Recomendations',
      icon: Icon(Icons.recommend, color: kprimarycolor),
    ),
    BottomNavigationBarItem(
      label: 'Profile',
      icon: Icon(Icons.person, color: kprimarycolor),
    ),
    BottomNavigationBarItem(
      label: 'Pregancy Form',
      icon: Icon(Icons.folder, color: kprimarycolor),
    ),
  ];
  List<Widget> Screens = [
    house(),
    calendar(),
    predectionPatient(),
    recomendation(),
    profile(),
    pregancyform()
  ];
  List<String> apppartitle = [
    'Home',
    'Calender',
    'predectionPatient',
    'Recomendations',
    'Profile',
    'Pregancy Form'
  ];
  void pagenavgation(int index) {
    currentindex = index;
    emit(NavgationInitial());
  }
}
