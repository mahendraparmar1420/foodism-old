class EventViewResponse {
  bool? success;
  EventViewData? data;
  String? userImage;


  EventViewResponse({this.success, this.data,this.userImage});

  EventViewResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? EventViewData.fromJson(json['data']) : null;
    userImage = json['user_image'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['user_image'] = userImage;

    return data;
  }
}

class EventViewData {
  int? id;
  int? userId;
  String? eventType;
  String? name;
  String? slug;
  String? description;
  String? startDate;
  String? endDate;
  String? onlineEventLink;
  String? offlineEventAddress;
  int? eventLanguage;
  String? aboutHost;
  String? termsCondition;
  int? status;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  int? cityId;
  City? city;
  List<Images>? images;
  List<Participant>? participant;
  CreatedBy? created_By;


  EventViewData(
      {this.id,
        this.userId,
        this.eventType,
        this.name,
        this.slug,
        this.description,
        this.startDate,
        this.endDate,
        this.onlineEventLink,
        this.offlineEventAddress,
        this.eventLanguage,
        this.aboutHost,
        this.termsCondition,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.createdAt,
        this.updatedAt,
        this.cityId,
        this.city,
        this.images,
        this.participant,
        this.created_By
      });

  EventViewData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventType = json['event_type'];
    name = json['name'];
    slug = json['slug'];
    description = json['description'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    onlineEventLink = json['online_event_link'];
    offlineEventAddress = json['offline_event_address'];
    eventLanguage = json['event_language'];
    aboutHost = json['about_host'];
    termsCondition = json['terms_condition'];
    status = json['status'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    cityId = json['city_id'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
    if (json['participant'] != null) {
      participant = <Participant>[];
      json['participant'].forEach((v) {
        participant!.add(Participant.fromJson(v));
      });
    }
    created_By = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['event_type'] = eventType;
    data['name'] = name;
    data['slug'] = slug;
    data['description'] = description;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['online_event_link'] = onlineEventLink;
    data['offline_event_address'] = offlineEventAddress;
    data['event_language'] = eventLanguage;
    data['about_host'] = aboutHost;
    data['terms_condition'] = termsCondition;
    data['status'] = status;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['city_id'] = cityId;
    if (city != null) {
      data['city'] = city!.toJson();
    }
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    if (participant != null) {
      data['participant'] = participant!.map((v) => v.toJson()).toList();
    }
    if (created_By != null) {
      data['createdBy'] = created_By!.toJson();
    }
    return data;
  }
}

class City {
  int? id;
  String? name;
  String? state;

  City({this.id, this.name, this.state});

  City.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['state'] = state;
    return data;
  }
}

class Participant {
  int? id;
  int? userId;
  int? eventId;

  Participant({this.id, this.userId, this.eventId});

  Participant.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventId = json['event_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['event_id'] = eventId;
    return data;
  }
}



class Images {
  int? id;
  int? eventId;
  String? image;
  int? isCoverPage;
  String? createdAt;
  String? updatedAt;

  Images(
      {this.id,
        this.eventId,
        this.image,
        this.isCoverPage,
        this.createdAt,
        this.updatedAt});

  Images.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventId = json['event_id'];
    image = json['image'];
    isCoverPage = json['is_cover_page'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['event_id'] = eventId;
    data['image'] = image;
    data['is_cover_page'] = isCoverPage;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class CreatedBy {
  int? id;
  String? name;

  CreatedBy({this.id, this.name});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
