import 'package:flutter/material.dart';

import 'Filter/model/entity/unit_response.dart';

class Ingredients {
  String? quantity;
  UnitList? unitList;

  String? ingredients;

  Ingredients({this.quantity, this.unitList, this.ingredients});
}

class RecipeSteps {
  TextEditingController? details;
  String? image;
  ScrollController? scrollController;

  RecipeSteps({this.details, this.image, this.scrollController});
}

class RecipeTranslate {
  int? id;
  String? name;

  RecipeTranslate({required this.id, required this.name});
}

class RecipeBrands {
  TextEditingController? brandName;
  TextEditingController? brandDetails;

  RecipeBrands({required this.brandName, required this.brandDetails});
}
