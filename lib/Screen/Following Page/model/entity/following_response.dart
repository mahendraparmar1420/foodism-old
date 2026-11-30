class FollowingResponse {
  bool? success;
  List<FollowingList>? data;
  List<Errors>? errors;

  FollowingResponse({this.success, this.data,this.errors});

  FollowingResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <FollowingList>[];
      json['data'].forEach((v) {
        data!.add(new FollowingList.fromJson(v));
      });
    }
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FollowingList {
  int? id;
  String? name;
  String? userimage;


  FollowingList({this.id, this.name,this.userimage});

  FollowingList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    userimage = json['userimage'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['userimage']=this.userimage;

    return data;
  }
}

class Errors {
  String? message;

  Errors({this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}
