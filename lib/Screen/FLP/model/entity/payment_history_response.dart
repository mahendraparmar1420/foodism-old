class PaymentHistoryResponse {
  bool? success;
  List<PaymenthistoryData>? data;

  PaymentHistoryResponse({this.success, this.data});

  PaymentHistoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <PaymenthistoryData>[];
      json['data'].forEach((v) {
        data!.add(new PaymenthistoryData.fromJson(v));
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

class PaymenthistoryData {
  int? id;
  int? userId;
  int? bankId;
  int? redemptionId;
  String? bankName;
  String? accountHolderName;
  String? bankBranchName;
  String? bankIfscCode;
  String? accountNumber;
  String? upiId;
  dynamic flpPoints;
  dynamic flpPointsValue;
  dynamic totalRupees;
  String? paymentType;
  dynamic remarks;
  int? createdBy;
  String? createdAt;

  PaymenthistoryData(
      {this.id,
        this.userId,
        this.bankId,
        this.redemptionId,
        this.bankName,
        this.accountHolderName,
        this.bankBranchName,
        this.bankIfscCode,
        this.accountNumber,
        this.upiId,
        this.flpPoints,
        this.flpPointsValue,
        this.totalRupees,
        this.paymentType,
        this.remarks,
        this.createdBy,
        this.createdAt});

  PaymenthistoryData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    bankId = json['bank_id'];
    redemptionId = json['redemption_id'];
    bankName = json['bank_name'];
    accountHolderName = json['account_holder_name'];
    bankBranchName = json['bank_branch_name'];
    bankIfscCode = json['bank_ifsc_code'];
    accountNumber = json['account_number'];
    upiId = json['upi_id'];
    flpPoints = json['flp_points'];
    flpPointsValue = json['flp_points_value'];
    totalRupees = json['total_rupees'];
    paymentType = json['payment_type'];
    remarks = json['remarks'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['bank_id'] = this.bankId;
    data['redemption_id'] = this.redemptionId;
    data['bank_name'] = this.bankName;
    data['account_holder_name'] = this.accountHolderName;
    data['bank_branch_name'] = this.bankBranchName;
    data['bank_ifsc_code'] = this.bankIfscCode;
    data['account_number'] = this.accountNumber;
    data['upi_id'] = this.upiId;
    data['flp_points'] = this.flpPoints;
    data['flp_points_value'] = this.flpPointsValue;
    data['total_rupees'] = this.totalRupees;
    data['payment_type'] = this.paymentType;
    data['remarks'] = this.remarks;
    data['created_by'] = this.createdBy;
    data['created_at'] = this.createdAt;
    return data;
  }
}
