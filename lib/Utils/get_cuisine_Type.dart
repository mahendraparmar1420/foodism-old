import 'package:foodism/Constraint/string_constraint.dart';

cuisineType(int id){
  var data;
  for (int i = 0; i < StringListConstraint.cuisinesType.length; i++) {
    if (StringListConstraint.cuisinesType.every((element) {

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