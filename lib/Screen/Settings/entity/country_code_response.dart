class CountryCodeResponse {
  bool? success;
  List<CoutryCode>? data;

  CountryCodeResponse({this.success, this.data});

  CountryCodeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <CoutryCode>[];
      json['data'].forEach((v) {
        data!.add(new CoutryCode.fromJson(v));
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

class CoutryCode {
  int? id;
  String? name;
  String? phonecode;

  CoutryCode({this.id, this.name, this.phonecode});

  CoutryCode.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phonecode = json['phonecode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['phonecode'] = this.phonecode;
    return data;
  }
}
