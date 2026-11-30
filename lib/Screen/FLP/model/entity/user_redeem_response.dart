class UserRedeemResponse {
  bool? success;
  Data? data;
  bool? fail;
  String? message;

  UserRedeemResponse({this.success, this.data,
    this.fail, this.message
  });

  UserRedeemResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    fail = json['fail'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['fail'] = fail;
    data['message'] = message;
    return data;
  }
}

class Data {
  dynamic flpPoints;
  String? notes;
  int? userId;
  dynamic flpPointsValue;
  String? ipAddress;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? id;

  Data(
      {this.flpPoints,
        this.notes,
        this.userId,
        this.flpPointsValue,
        this.ipAddress,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    flpPoints = json['flp_points'];
    notes = json['notes'];
    userId = json['user_id'];
    flpPointsValue = json['flp_points_value'];
    ipAddress = json['ip_address'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['flp_points'] = flpPoints;
    data['notes'] = notes;
    data['user_id'] = userId;
    data['flp_points_value'] = flpPointsValue;
    data['ip_address'] = ipAddress;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['id'] = id;
    return data;
  }
}
