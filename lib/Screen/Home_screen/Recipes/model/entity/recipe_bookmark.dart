class RecipeBookMarkResponse {
  bool? success;
  Data? data;

  RecipeBookMarkResponse({this.success, this.data});

  RecipeBookMarkResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<EventsBookMarks>? events;
  List<RecipeBookMarks>? recipes;
  List<TreatsBookMarks>? treats;

  Data({this.events, this.recipes});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['Events'] != null) {
      events = <EventsBookMarks>[];
      json['Events'].forEach((v) {
        events!.add(new EventsBookMarks.fromJson(v));
      });
    }
    if (json['Recipes'] != null) {
      recipes = <RecipeBookMarks>[];
      json['Recipes'].forEach((v) {
        recipes!.add(new RecipeBookMarks.fromJson(v));
      });
    }
    if (json['Treats'] != null) {
      treats = <TreatsBookMarks>[];
      json['Treats'].forEach((v) {
        treats!.add(new TreatsBookMarks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.events != null) {
      data['Events'] = this.events!.map((v) => v.toJson()).toList();
    }
    if (this.recipes != null) {
      data['Recipes'] = this.recipes!.map((v) => v.toJson()).toList();
    }
    if (this.treats != null) {
      data['Treats'] = this.treats!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EventsBookMarks {
  int? id;
  String? slug;
  String? name;
  String? image;

  EventsBookMarks({this.id, this.slug, this.name, this.image});

  EventsBookMarks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slug = json['slug'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['slug'] = this.slug;
    data['name'] = this.name;
    data['image'] = this.image;
    return data;
  }
}

class RecipeBookMarks {
  int? id;
  String? slug;
  String? name;
  String? image;
  String? recipeType;

  RecipeBookMarks({this.id, this.slug, this.name, this.image, this.recipeType});

  RecipeBookMarks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slug = json['slug'];
    name = json['name'];
    image = json['image'];
    recipeType = json['recipe_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['slug'] = this.slug;
    data['name'] = this.name;
    data['image'] = this.image;
    data['recipe_type'] = this.recipeType;
    return data;
  }
}

class TreatsBookMarks {
  int? id;
  // Null? slug;
  String? name;
  String? image;
  String? treatType;

  TreatsBookMarks({this.id, this.name, this.image, this.treatType});

  TreatsBookMarks.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    // slug = json['slug'];
    name = json['name'];
    image = json['image'];
    treatType = json['treat_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    // data['slug'] = this.slug;
    data['name'] = this.name;
    data['image'] = this.image;
    data['treat_type'] = this.treatType;
    return data;
  }
}