import 'package:foodism/Constraint/string_constraint.dart';

unitType(int id){
  var data;
  for (int i = 0; i < StringListConstraint.unitList.length; i++) {
    if (StringListConstraint.unitList.every((element) {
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