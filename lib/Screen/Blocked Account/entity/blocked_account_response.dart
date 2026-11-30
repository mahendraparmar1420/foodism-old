/// File Name : blocked_account_response.dart
/// Created by: Aatman Shah
/// Created Date : 10-SEPT-2022
/// Purpose : for blocked account response

class BlockedAccountResponse {
  bool? success;
  List<BlockedAccountData>? data;
  List<Errors>? errors;

  BlockedAccountResponse({this.success, this.data,this.errors});

  BlockedAccountResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <BlockedAccountData>[];
      json['data'].forEach((v) {
        data!.add(new BlockedAccountData.fromJson(v));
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

class BlockedAccountData {
  int? userId;
  String? name;
  int? cityId;
  String? userimage;

  BlockedAccountData({this.userId, this.name, this.cityId,this.userimage});

  BlockedAccountData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    cityId = json['city_id'];
    userimage = json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['city_id'] = this.cityId;
    data['userimage'] = this.userimage;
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