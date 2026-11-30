class TreatCategoryResponse {
  bool? success;
  List<TreatCategoryList>? data;

  TreatCategoryResponse({this.success, this.data});

  TreatCategoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <TreatCategoryList>[];
      json['data'].forEach((v) {
        data!.add(TreatCategoryList.fromJson(v));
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

class TreatCategoryList {
  int? id;
  String? name;
  String? status;

  TreatCategoryList({this.id, this.name, this.status});

  TreatCategoryList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    return data;
  }
}
