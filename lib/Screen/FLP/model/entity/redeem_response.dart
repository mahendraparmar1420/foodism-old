class RedeemResponse {
  bool? success;
  RedeemResponseData? data;
  List<Errors>? errors;

  RedeemResponse({this.success, this.data,this.errors});

  RedeemResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
    data = json['data'] != null ? new RedeemResponseData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RedeemResponseData {
  int? totalFLPPoints;
  int? totalAvailableFLPPoints;
  int? totalFLPRedemptionPendingPoints;
  int? totalFLPCompletedPoints;

  RedeemResponseData(
      {this.totalFLPPoints,
        this.totalAvailableFLPPoints,
        this.totalFLPRedemptionPendingPoints,
        this.totalFLPCompletedPoints});

  RedeemResponseData.fromJson(Map<String, dynamic> json) {
    totalFLPPoints = json['totalFLPPoints'];
    totalAvailableFLPPoints = json['totalAvailableFLPPoints'];
    totalFLPRedemptionPendingPoints = json['totalFLPRedemptionPendingPoints'];
    totalFLPCompletedPoints = json['totalFLPCompletedPoints'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalFLPPoints'] = this.totalFLPPoints;
    data['totalAvailableFLPPoints'] = this.totalAvailableFLPPoints;
    data['totalFLPRedemptionPendingPoints'] =
        this.totalFLPRedemptionPendingPoints;
    data['totalFLPCompletedPoints'] = this.totalFLPCompletedPoints;
    return data;
  }
}

class Errors {
  String? rule;
  String? field;
  String? message;

  Errors({this.rule, this.field, this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    rule = json['rule'];
    field = json['field'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rule'] = this.rule;
    data['field'] = this.field;
    data['message'] = this.message;
    return data;
  }
}