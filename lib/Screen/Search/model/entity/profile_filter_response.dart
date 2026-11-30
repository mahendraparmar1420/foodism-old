class ProfileFilterResponse {
  bool? success;
  List<ProfileFilterData>? data;
  Meta? meta;

  ProfileFilterResponse({this.success, this.data,this.meta});

  ProfileFilterResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <ProfileFilterData>[];
      json['data'].forEach((v) {
        data!.add(new ProfileFilterData.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class ProfileFilterData {
  int? id;
  String? name;
  int? cityId;
  int? chatId;
  String? handler;
  String? userImage;

  ProfileFilterData({this.id, this.name, this.cityId, this.userImage,this.chatId,this.handler});

  ProfileFilterData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    cityId = json['city_id'];
    chatId = json['chat_id'];
    handler = json['handler'];
    userImage = json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['city_id'] = this.cityId;
    data['chat_id'] = this.chatId;
    data['handler'] = this.handler;
    data['userimage'] = userImage;
    return data;
  }
}
class Meta {
  int? total;
  // int? perPage;
  // int? currentPage;
  // int? lastPage;
  // int? firstPage;
  // String? firstPageUrl;
  // String? lastPageUrl;
  // Null? nextPageUrl;
  // String? previousPageUrl;

  Meta(
      {this.total,
        // this.perPage,
        // this.currentPage,
        // this.lastPage,
        // this.firstPage,
        // this.firstPageUrl,
        // this.lastPageUrl,
        // this.nextPageUrl,
        // this.previousPageUrl
      });

  Meta.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    // perPage = json['per_page'];
    // currentPage = json['current_page'];
    // lastPage = json['last_page'];
    // firstPage = json['first_page'];
    // firstPageUrl = json['first_page_url'];
    // lastPageUrl = json['last_page_url'];
    // nextPageUrl = json['next_page_url'];
    // previousPageUrl = json['previous_page_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    // data['per_page'] = this.perPage;
    // data['current_page'] = this.currentPage;
    // data['last_page'] = this.lastPage;
    // data['first_page'] = this.firstPage;
    // data['first_page_url'] = this.firstPageUrl;
    // data['last_page_url'] = this.lastPageUrl;
    // data['next_page_url'] = this.nextPageUrl;
    // data['previous_page_url'] = this.previousPageUrl;
    return data;
  }
}