class EditBankResponse {
  bool? success;
  EditBankData? data;
  List<Errors>? errors;

  EditBankResponse({this.success, this.data,this.errors});

  EditBankResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
    data = json['data'] != null ? new EditBankData.fromJson(json['data']) : null;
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

class EditBankData {
  int? id;
  int? userId;
  String? accountHolderName;
  String? accountNumber;
  String? bankName;
  String? bankBranchName;
  String? bankBranchCode;
  String? bankIfscCode;
  String? isPrimary;
  int? status;
  String? ipAddress;
  String? createdAt;
  String? updatedAt;

  EditBankData(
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
        this.updatedAt});

  EditBankData.fromJson(Map<String, dynamic> json) {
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
