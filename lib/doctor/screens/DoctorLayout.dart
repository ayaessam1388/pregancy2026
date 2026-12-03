import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/core/globalData.dart';
import '../../storage/storage_repo_impl.dart';
import '../constants.dart';
import '../cubit/navgation_cubit/navgation_cubit/navgation_cubit.dart';
import '../../shared_screen/loginScreen.dart';
import '../weidgetes/bottom_navigation_bar.dart';

class homepage extends StatefulWidget {
  static String homeid = 'homedoctor';

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  getUser() {
    var user = FirebaseAuth.instance.currentUser;
    print(user?.email);
  }

  final FirebaseAuth auth = FirebaseAuth.instance;
  signOut() async {
    await auth.signOut();
    Navigator.of(context)
        .pushNamedAndRemoveUntil(Login.logid, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NavgationCubitDoctor, NavgationDoctorState>(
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
                      StorageRepoImpl().deleteAll();
                      globalData.userData = null;
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => Login()));
                    })
              ],
              backgroundColor: kprimarycolor,
              title: Text(
                ' ${BlocProvider.of<NavgationCubitDoctor>(context).apppartitle[BlocProvider.of<NavgationCubitDoctor>(context).currentindex]}',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            body: BlocProvider.of<NavgationCubitDoctor>(context).Screens[
                BlocProvider.of<NavgationCubitDoctor>(context).currentindex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex:
                  BlocProvider.of<NavgationCubitDoctor>(context).currentindex,
              items: BlocProvider.of<NavgationCubitDoctor>(context).ITEMS,
              onTap: (index) {
                BlocProvider.of<NavgationCubitDoctor>(context)
                    .pagenavgation(index);
              },
            ));
      },
    );
  }
}
