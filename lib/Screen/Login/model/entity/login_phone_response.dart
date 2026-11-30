class LoginPhoneResponse {
  bool? success;
  String? message;
  List<Errors>? errors;
  bool? fail;

  LoginPhoneResponse({this.success, this.message,this.errors,this.fail,});

  LoginPhoneResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
    fail = json['fail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    data['fail'] = this.fail;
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