class UserBankListResponse {
  bool? success;
  List<UserBankList>? data;

  UserBankListResponse({this.success, this.data});

  UserBankListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <UserBankList>[];
      json['data'].forEach((v) {
        data!.add(new UserBankList.fromJson(v));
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

class UserBankList {
  int? id;
  int? userId;
  String? accountHolderName;
  String? accountNumber;
  String? bankName;
  String? bankBranchName;
  String? bankBranchCode;
  String? bankIfscCode;
  int? isPrimary;
  int? status;
  String? ipAddress;
  String? createdAt;
  String? updatedAt;
  String? upiID;

  UserBankList(
      {this.id,
        this.userId,
        this.accountHolderName,
        this.accountNumber,
        this.bankName,
        this.bankBranchName,
        this.bankBranchCode,
        this.bankIfscCode,
        this.isPrimary,
        this.status,
        this.ipAddress,
        this.createdAt,
        this.updatedAt,
        this.upiID,
      });

  UserBankList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    accountHolderName = json['account_holder_name'];
    accountNumber = json['account_number'];
    bankName = json['bank_name'];
    bankBranchName = json['bank_branch_name'];
    bankBranchCode = json['bank_branch_code'];
    bankIfscCode = json['bank_ifsc_code'];
    isPrimary = json['is_primary'];
    status = json['status'];
    ipAddress = json['ip_address'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    upiID = json['upi_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['account_holder_name'] = this.accountHolderName;
    data['account_number'] = this.accountNumber;
    data['bank_name'] = this.bankName;
    data['bank_branch_name'] = this.bankBranchName;
    data['bank_branch_code'] = this.bankBranchCode;
    data['bank_ifsc_code'] = this.bankIfscCode;
    data['is_primary'] = this.isPrimary;
    data['status'] = this.status;
    data['ip_address'] = this.ipAddress;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['upi_id'] = this.upiID;
    return data;
  }
}
