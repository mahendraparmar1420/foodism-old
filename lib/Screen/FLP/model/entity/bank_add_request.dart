class UserBankAddRequest {
  String? accountHolderName;
  String? accountNumber;
  String? bankName;
  String? bankBranchCode;
  String? bankBranchName;
  String? bankIfscCode;
  String? isPrimary;
  String? bankUPI;

  UserBankAddRequest(
      {this.accountHolderName,
        this.accountNumber,
        this.bankName,
        this.bankBranchCode,
        this.bankBranchName,
        this.bankIfscCode,
        this.isPrimary,
        this.bankUPI
      });

  UserBankAddRequest.fromJson(Map<String, dynamic> json) {
    accountHolderName = json['account_holder_name'];
    accountNumber = json['account_number'];
    bankName = json['bank_name'];
    bankBranchCode = json['bank_branch_code'];
    bankBranchName = json['bank_branch_name'];
    bankIfscCode = json['bank_ifsc_code'];
    isPrimary = json['is_primary'];
    bankUPI = json['upi_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['account_holder_name'] = this.accountHolderName;
    data['account_number'] = this.accountNumber;
    data['bank_name'] = this.bankName;
    data['bank_branch_code'] = this.bankBranchCode;
    data['bank_branch_name'] = this.bankBranchName;
    data['bank_ifsc_code'] = this.bankIfscCode;
    data['is_primary'] = this.isPrimary;
    data['upi_id'] = this.bankUPI;
    return data;
  }
}
