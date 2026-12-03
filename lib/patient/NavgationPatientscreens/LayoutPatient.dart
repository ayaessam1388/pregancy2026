import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/shared_screen/cache_helper.dart';
import 'package:pregancy/storage/storage_repo.dart';
import 'package:pregancy/storage/storage_repo_impl.dart';
import '../../core/globalData.dart';
import '../../shared_screen/loginScreen.dart';
import '../constants.dart';
import '../cubit/navgation_cubit/navgation_cubit/navgation_cubit.dart';

class LayoutPatient extends StatefulWidget {
  static String homeid = 'homePatient';

  @override
  State<LayoutPatient> createState() => _LayoutPatientState();
}

class _LayoutPatientState extends State<LayoutPatient> {
  getUser() {
    var user = FirebaseAuth.instance.currentUser;
    print(user?.email);
  }

  final FirebaseAuth auth = FirebaseAuth.instance;
  signOut() async {
    await auth.signOut();
    Navigator.pushReplacement(context as BuildContext,
        MaterialPageRoute(builder: (context) => Login()));
    CacheHelper.removeData(key: 'type');
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NavgationCubitPatient, NavgationPatientState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                    icon: Icon(Icons.logout),
                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();
                      // StorageRepoImpl().deleteAll();
                      // globalData.userData = null;
                      CacheHelper.removeData(key: 'type');
                      Navigator.pushNamedAndRemoveUntil(
                          context, Login.logid, (route) => false);
                    })
              ],
              backgroundColor: kprimarycolor,
              title: Text(
                ' ${BlocProvider.of<NavgationCubitPatient>(context).apppartitle[BlocProvider.of<NavgationCubitPatient>(context).currentindex]}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            body: BlocProvider.of<NavgationCubitPatient>(context).Screens[
                BlocProvider.of<NavgationCubitPatient>(context).currentindex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex:
                  BlocProvider.of<NavgationCubitPatient>(context).currentindex,
              items: BlocProvider.of<NavgationCubitPatient>(context).ITEMS,
              onTap: (index) {
                BlocProvider.of<NavgationCubitPatient>(context)
                    .pagenavgation(index);
              },
            ));
      },
    );
  }
}
