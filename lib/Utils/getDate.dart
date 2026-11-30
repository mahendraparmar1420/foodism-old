import 'package:intl/intl.dart';

getDate(_date)
{
  print(_date);
  var strToDateTime = DateTime.parse(_date.toString());
  DateFormat format = DateFormat('dd MMM yyyy');
  return format.format(strToDateTime);
}