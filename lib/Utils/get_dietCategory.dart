import 'package:foodism/Constraint/string_constraint.dart';

dietCategory(int id){
  var data;
  for (int i = 0; i < StringListConstraint.dietCategory.length; i++) {
    if (StringListConstraint.dietCategory.every((element) {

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