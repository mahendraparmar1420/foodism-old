class ModelReferral {
  String? name;
  String? time;
  String? type;
  String? amount;

  ModelReferral({this.name, this.time, this.amount, this.type});
}

class ModelBankList {
  String? holderName;
  String? accountNumber;
  String? bankName;
  String? bankBranchCode;
  String? bankIfscCode;
  String? bankBranchName;
  bool? isPrimary;

  ModelBankList(
      {this.accountNumber,
      this.bankBranchCode,
      this.bankIfscCode,
      this.bankName,
      this.holderName,
      this.bankBranchName,
      this.isPrimary});
}
