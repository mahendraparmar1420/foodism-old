class AddParticipantResponse {
  bool? success;
  // addParticipantData? data;
  bool? fail;
  String? message;

  List<Errors>? errors;
  AddParticipantResponse({this.success,
    // this.data,
    this.errors,this.message,this.fail});

  AddParticipantResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    // data = json['data'] != null ? new addParticipantData.fromJson(json['data']) : null;
    fail = json['fail'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['fail'] = this.fail;
    data['message'] = this.message;

    // if (this.data != null) {
    //   data['data'] = this.data!.toJson();
    // }
    if (this.errors != null) {
      data['errors'] = this.errors!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class addParticipantData {
  int? eventId;
  String? fullName;
  String? email;
  String? phone;
  String? communicationPreference;
  int? userId;
  String? ipAddress;
  String? registerAt;
  String? updatedAt;
  int? id;

  addParticipantData(
      {this.eventId,
        this.fullName,
        this.email,
        this.phone,
        this.communicationPreference,
        this.userId,
        this.ipAddress,
        this.registerAt,
        this.updatedAt,
        this.id});

  addParticipantData.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
    fullName = json['full_name'];
    email = json['email'];
    phone = json['phone'];
    communicationPreference = json['communication_preference'];
    userId = json['user_id'];
    ipAddress = json['ip_address'];
    registerAt = json['register_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['event_id'] = this.eventId;
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['communication_preference'] = this.communicationPreference;
    data['user_id'] = this.userId;
    data['ip_address'] = this.ipAddress;
    data['register_at'] = this.registerAt;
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
