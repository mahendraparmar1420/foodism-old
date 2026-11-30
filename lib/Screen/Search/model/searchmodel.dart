import 'package:flutter/material.dart';

class RecipesSearch{
 String? imageUrl;
 String? name;
 String? time;

 RecipesSearch({this.name,this.imageUrl,this.time});
}

class EventsSearch{
  String? imageUrl;
  String? name;
  int? count;

  EventsSearch({this.name,this.imageUrl,this.count});
}

class ProfilesSearch{
IconData? iconData;
String? name;
String? city;
bool? value;

  ProfilesSearch({this.iconData,this.name,this.value,this.city});
}