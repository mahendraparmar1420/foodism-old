class DishSortResponse {
  bool? success;
  List<DishSortList>? data;

  DishSortResponse({this.success, this.data});

  DishSortResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <DishSortList>[];
      json['data'].forEach((v) {
        data!.add(new DishSortList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DishSortList {
  int? id;
  String? name;
  int? status;


  DishSortList(
      {this.id,
        this.name,
        this.status});

  DishSortList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['status'] = this.status;
    return data;
  }
}
