import 'package:intl/intl.dart';

convertIntoDate(String StartingDate, String endingDate)
{
  var strToDateTime = DateTime.parse(StartingDate.toString());
  final convertLocal1 = strToDateTime;
  DateFormat format = DateFormat('dd MMM yyyy');
 var  strDate = format.format(convertLocal1);

  var endToDateTime = DateTime.parse(endingDate.toString());
  final convertLocal2 = endToDateTime;
  print(convertLocal2);
  var endDate = format.format(convertLocal2);

  return "${strDate} - ${endDate}";
}

convertIntoTime(String StartingDate, String endingDate)
{
  var strToDateTime = DateTime.parse(StartingDate.toString());
  final convertLocal1 = strToDateTime;
  DateFormat format = DateFormat('hh:mm a');
  var  strDate = format.format(convertLocal1);

  var endToDateTime = DateTime.parse(endingDate.toString());
  final convertLocal2 = endToDateTime;
  print(convertLocal2);
  var endDate = format.format(convertLocal2);

  return "${strDate} - ${endDate}";
}

getDifferenceBetweenStartToNow(String StartingDate)
{
  var strToDateTime = DateTime.parse(StartingDate.toString());
  var difference =
      DateTime.now().difference(strToDateTime).inDays;

print("Difference :- $difference)");
  return difference;
}