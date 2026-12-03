import 'package:intl/intl.dart';

String dateTimeFormat(String date) {
  final f = DateFormat('hh:mm');
  return f.format(DateTime.parse(date));
}
