class DietCategoryResponse {
  bool? success;
  List<DietCategoryList>? data;

  DietCategoryResponse({this.success, this.data});

  DietCategoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <DietCategoryList>[];
      json['data'].forEach((v) {
        data!.add(DietCategoryList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DietCategoryList {
  int? id;
  String? name;
  String? foodBgImage;

  DietCategoryList({this.id, this.name,this.foodBgImage});

  DietCategoryList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    foodBgImage = json['food_bg_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['food_bg_image'] = foodBgImage;
    return data;
  }
}
