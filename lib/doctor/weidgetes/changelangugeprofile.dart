import 'package:flutter/material.dart';
import 'package:pregancy/doctor/constants.dart';

class changelanguageprofile extends StatelessWidget {
  changelanguageprofile({super.key, required this.onpressed});
  VoidCallback onpressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.language_outlined,
          color: kprimarycolor,
          size: 35,
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            height: 50,
            alignment: AlignmentDirectional.center,
            child: const Text(
              'Language',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        const SizedBox(
          width: 170,
        ),
        IconButton(
            onPressed: onpressed,
            icon: const Icon(
              Icons.arrow_drop_down_sharp,
              size: 33,
              color: kprimarycolor,
            ))
      ],
    );
  }
}
