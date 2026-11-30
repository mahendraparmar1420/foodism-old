class FeedBackResponse {
  bool? success;
  Data? data;
  List<Errors>? errors;
  FeedBackResponse({this.success, this.data,this.errors});

  FeedBackResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    if (json['errors'] != null) {
      errors = <Errors>[];
      json['errors'].forEach((v) {
        errors!.add(new Errors.fromJson(v));
      });
    }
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

class Data {
  String? name;
  String? email;
  String? mobileNumber;
  String? location;
  String? organization;
  String? igMedia;
  String? trMedia;
  String? fbMedia;
  String? lnMedia;
  String? other;
  String? applicable;
  String? foodIndustry;
  String? collaborateWithUs;
  String? collaborateWithYou;
  String? fUpdates;
  String? anythings;
  String? dob;
  int? userId;
  String? createdAt;
  String? updatedAt;
  int? id;

  Data(
      {this.name,
        this.email,
        this.mobileNumber,
        this.location,
        this.organization,
        this.igMedia,
        this.trMedia,
        this.fbMedia,
        this.lnMedia,
        this.other,
        this.applicable,
        this.foodIndustry,
        this.collaborateWithUs,
        this.collaborateWithYou,
        this.fUpdates,
        this.anythings,
        this.dob,
        this.userId,
        this.createdAt,
        this.updatedAt,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    mobileNumber = json['mobile_number'];
    location = json['location'];
    organization = json['organization'];
    igMedia = json['ig_media'];
    trMedia = json['tr_media'];
    fbMedia = json['fb_media'];
    lnMedia = json['ln_media'];
    other = json['other'];
    applicable = json['applicable'];
    foodIndustry = json['food_industry'];
    collaborateWithUs = json['collaborate_with_us'];
    collaborateWithYou = json['collaborate_with_you'];
    fUpdates = json['f_updates'];
    anythings = json['anythings'];
    dob = json['dob'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile_number'] = this.mobileNumber;
    data['location'] = this.location;
    data['organization'] = this.organization;
    data['ig_media'] = this.igMedia;
    data['tr_media'] = this.trMedia;
    data['fb_media'] = this.fbMedia;
    data['ln_media'] = this.lnMedia;
    data['other'] = this.other;
    data['applicable'] = this.applicable;
    data['food_industry'] = this.foodIndustry;
    data['collaborate_with_us'] = this.collaborateWithUs;
    data['collaborate_with_you'] = this.collaborateWithYou;
    data['f_updates'] = this.fUpdates;
    data['anythings'] = this.anythings;
    data['dob'] = this.dob;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['id'] = this.id;
    return data;
  }


}
class Errors {
  String? message;

  Errors({this.message});

  Errors.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}
