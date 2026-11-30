class UserRedeemRequestListingResponse {
  bool? success;
  List<UserPointRedeemRequestHistoryList>? data;

  UserRedeemRequestListingResponse({this.success, this.data});

  UserRedeemRequestListingResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <UserPointRedeemRequestHistoryList>[];
      json['data'].forEach((v) {
        data!.add(new UserPointRedeemRequestHistoryList.fromJson(v));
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

class UserPointRedeemRequestHistoryList {
  int? id;
  int? userId;
  dynamic flpPoints;
  dynamic flpPointsValue;
  String? notes;
  String? ipAddress;
  int? status;
  String? createdAt;
  String? updatedAt;

  UserPointRedeemRequestHistoryList(
      {this.id,
        this.userId,
        this.flpPoints,
        this.flpPointsValue,
        this.notes,
        this.ipAddress,
        this.status,
        this.createdAt,
        this.updatedAt});

  UserPointRedeemRequestHistoryList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    flpPoints = json['flp_points'];
    flpPointsValue = json['flp_points_value'];
    notes = json['notes'];
    ipAddress = json['ip_address'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['flp_points'] = this.flpPoints;
    data['flp_points_value'] = this.flpPointsValue;
    data['notes'] = this.notes;
    data['ip_address'] = this.ipAddress;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
