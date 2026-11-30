import 'package:foodism/Constraint/string_constraint.dart';

cityName(int id){
  var data;
  for (int i = 0; i < StringListConstraint.cityData.length; i++) {
    if (StringListConstraint.cityData.every((element) {

      if(element.id == id)
      {
        data =  "${element.name}";
      }
      return true;

    }
    ));

  }
  return data == null ? "" : data;
}