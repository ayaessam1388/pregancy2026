import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pregancy/constants.dart';
import 'package:pregancy/cubit/kickcounter_cubit/kickcouter_state.dart';
import '../cubit/kickcounter_cubit/kickcounter_cubit.dart';

class kickcounter extends StatelessWidget {
  static String kickcounterid = 'kick';
  @override
  int? kickpoints;
  Widget build(BuildContext context) {
    return BlocConsumer<kickcouter, kickcounterstate>(
      listener: (context, state) {
        kickpoints = BlocProvider.of<kickcouter>(context).kickcounter;
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: kprimarycolor,
            title: Text(
              'Kick Counter',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          body: Center(
            child: Column(children: [
              Row(
                children: [
                  Center(
                    child: Text(
                      '${BlocProvider.of<kickcouter>(context).kickcounter}',
                      style: TextStyle(color: Colors.black, fontSize: 150),
                    ),
                  )
                ],
              ),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kprimarycolor,
                        minimumSize: Size(150, 50)),
                    onPressed: () {
                      BlocProvider.of<kickcouter>(context).increment(points: 1);
                    },
                    child: Text(
                      'Kick',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Spacer(
                    flex: 1,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kprimarycolor,
                        minimumSize: Size(150, 50)),
                    onPressed: () {
                      BlocProvider.of<kickcouter>(context).reset();
                    },
                    child: Text(
                      'Reset',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              )
            ]),
          ),
        );
      },
    );
  }
}
