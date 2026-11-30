class FoodismPointRedeemedHistoryResponse {
  bool? success;
  List<RedeemedHistoryList>? data;

  FoodismPointRedeemedHistoryResponse({this.success, this.data});

  FoodismPointRedeemedHistoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <RedeemedHistoryList>[];
      json['data'].forEach((v) {
        data!.add(new RedeemedHistoryList.fromJson(v));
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

class RedeemedHistoryList {
  int? id;
  int? userId;
  dynamic flpPoints;
  dynamic flpPointsValue;
  String? notes;
  String? ipAddress;
  int? status;
  String? createdAt;
  String? updatedAt;

  RedeemedHistoryList(
      {this.id,
        this.userId,
        this.flpPoints,
        this.flpPointsValue,
        this.notes,
        this.ipAddress,
        this.status,
        this.createdAt,
        this.updatedAt});

  RedeemedHistoryList.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['flp_points'] = flpPoints;
    data['flp_points_value'] = flpPointsValue;
    data['notes'] = notes;
    data['ip_address'] = ipAddress;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
