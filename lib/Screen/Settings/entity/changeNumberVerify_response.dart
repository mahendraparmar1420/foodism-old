/// File Name :changeNumberVerify_response.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for mobile verify response

class ChangeMobileVerifyResponse {
  bool? success;
  String? message;
  List<Errors>? errors;

  ChangeMobileVerifyResponse({this.success, this.message,this.errors});

  ChangeMobileVerifyResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(Errors.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (errors != null) {
      data['errors'] = errors!.map((v) => v.toJson()).toList();
    }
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rule'] = rule;
    data['field'] = field;
    data['message'] = message;
    return data;
  }
}
