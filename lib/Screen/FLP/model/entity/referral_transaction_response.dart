class UserTransaction {
  bool? success;
  List<ReferralTransaction>? data;

  UserTransaction({this.success, this.data});

  UserTransaction.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ReferralTransaction>[];
      json['data'].forEach((v) {
        data!.add(new ReferralTransaction.fromJson(v));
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

class ReferralTransaction {
  int? id;
  int? userId;
  String? type;
  int? referenceId;
  String? referenceType;
  dynamic flpBalanceBefore;
  dynamic flpPoints;
  dynamic flpBalanceAfter;
  String? remarks;
  String? ipAddress;
  String? createdAt;
  String? updatedAt;
  int? createdBy;

  ReferralTransaction(
      {this.id,
        this.userId,
        this.type,
        this.referenceId,
        this.referenceType,
        this.flpBalanceBefore,
        this.flpPoints,
        this.flpBalanceAfter,
        this.remarks,
        this.ipAddress,
        this.createdAt,
        this.updatedAt,
        this.createdBy});

  ReferralTransaction.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    type = json['type'];
    referenceId = json['reference_id'];
    referenceType = json['reference_type'];
    flpBalanceBefore = json['flp_balance_before'];
    flpPoints = json['flp_points'];
    flpBalanceAfter = json['flp_balance_after'];
    remarks = json['remarks'];
    ipAddress = json['ip_address'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    createdBy = json['created_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['type'] = this.type;
    data['reference_id'] = this.referenceId;
    data['reference_type'] = this.referenceType;
    data['flp_balance_before'] = this.flpBalanceBefore;
    data['flp_points'] = this.flpPoints;
    data['flp_balance_after'] = this.flpBalanceAfter;
    data['remarks'] = this.remarks;
    data['ip_address'] = this.ipAddress;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['created_by'] = this.createdBy;
    return data;
  }
}
