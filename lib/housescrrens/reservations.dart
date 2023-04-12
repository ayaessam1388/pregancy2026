import 'package:flutter/material.dart';

class reservations extends StatefulWidget {
  static String reservationsid = 'reservations';
  const reservations({Key? key}) : super(key: key);

  @override
  State<reservations> createState() => _reservationsState();
}

class _reservationsState extends State<reservations> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Reservation'),
        backgroundColor: Color(0xFFE57A7A),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(70),
        child: FloatingActionButton(
          backgroundColor: Color(0xFFE57A7A),
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
          onPressed: () {
            showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text('Reservation'),
                    content: Form(
                      child: Column(
                        children: [
                          TextFormField(
                            decoration:
                                InputDecoration(hintText: 'Patient Name'),
                          ),
                          TextFormField(
                            decoration:
                                InputDecoration(hintText: 'Doctor Name'),
                          ),
                          DropdownButton<String>(
                            isExpanded: true,
                            //dropdownColor: Color(0xFFD9D9D9),

                            borderRadius: BorderRadius.circular(10),
                            //style:TextStyle(color: Color(0xFFE57A7A)),

                            //iconDisabledColor: Color(0xFFD9D9D9),
                            hint: Text(
                              'Available date',
                            ),
                            //style: TextStyle(color: Color(0xFFE57A7A),fontFamily: 'Lemon'),),

                            items: <String>[
                              '22/2/2023 1pm',
                              '22/2/2023 5pm',
                            ].map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (_) {},
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: MaterialButton(
                                elevation: 5.0,
                                color: Color(0xFFE57A7A),
                                padding: EdgeInsets.symmetric(
                                    vertical: 20, horizontal: 80),
                                child: Text(
                                  'add',
                                  style: TextStyle(
                                      color: Color(0xFFEFEFEF),
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Lemon'),
                                ),
                                shape: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(50)),
                                onPressed: () {}),
                          ),
                        ],
                      ),
                    ),
                  );
                });
          },
        ),
      ),
    );
  }
}
