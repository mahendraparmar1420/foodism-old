class EventListResponse {
  bool? success;
  Event? data;

  EventListResponse({this.success, this.data});

  EventListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Event.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}
class Event {
  Meta? meta;
  List<EventDataList>? data;

  Event({this.meta, this.data});

  Event.fromJson(Map<String, dynamic> json) {
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    if (json['data'] != null) {
      data = <EventDataList>[];
      json['data'].forEach((v) {
        data!.add(EventDataList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Meta {
  int? total;
  int? perPage;
  int? currentPage;
  int? lastPage;
  int? firstPage;
  String? firstPageUrl;
  String? lastPageUrl;
  String? nextPageUrl;
  String? previousPageUrl;

  Meta(
      {this.total,
        this.perPage,
        this.currentPage,
        this.lastPage,
        this.firstPage,
        this.firstPageUrl,
        this.lastPageUrl,
        this.nextPageUrl,
        this.previousPageUrl});

  Meta.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    perPage = json['per_page'];
    currentPage = json['current_page'];
    lastPage = json['last_page'];
    firstPage = json['first_page'];
    firstPageUrl = json['first_page_url'];
    lastPageUrl = json['last_page_url'];
    nextPageUrl = json['next_page_url'];
    previousPageUrl = json['previous_page_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['per_page'] = perPage;
    data['current_page'] = currentPage;
    data['last_page'] = lastPage;
    data['first_page'] = firstPage;
    data['first_page_url'] = firstPageUrl;
    data['last_page_url'] = lastPageUrl;
    data['next_page_url'] = nextPageUrl;
    data['previous_page_url'] = previousPageUrl;
    return data;
  }
}

class EventDataList {
  int? id;
  int? userId;
  String? eventType;
  String? name;
  String? slug;
  String? description;
  String? onlineEventLink;
  String? offlineEventAddress;
  int? cityId;
  String? startDate;
  String? endDate;
  String? createdAt;
  List<String>? images;
  List<Participant>? participant;
  CreatedBy? createdBy;
  String? userimage;

  EventDataList(
      {this.id,
        this.userId,
        this.eventType,
        this.name,
        this.slug,
        this.description,
        this.onlineEventLink,
        this.offlineEventAddress,
        this.cityId,
        this.startDate,
        this.endDate,
        this.createdAt,
        this.images,
        this.participant,
        this.createdBy,
        this.userimage});

  EventDataList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    eventType = json['event_type'];
    name = json['name'];
    slug = json['slug'];
    description = json['description'];
    onlineEventLink = json['online_event_link'];
    offlineEventAddress = json['offline_event_address'];
    cityId = json['city_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    createdAt = json['created_at'];
    images = json['images'].cast<String>();
    if (json['participant'] != null) {
      participant = <Participant>[];
      json['participant'].forEach((v) {
        participant!.add(Participant.fromJson(v));
      });
    }
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    userimage = json['userimage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['event_type'] = eventType;
    data['name'] = name;
    data['slug'] = slug;
    data['description'] = description;
    data['online_event_link'] = onlineEventLink;
    data['offline_event_address'] = offlineEventAddress;
    data['city_id'] = cityId;
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    data['created_at'] = createdAt;
    data['images'] = images;
    if (participant != null) {
      data['participant'] = participant!.map((v) => v.toJson()).toList();
    }
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    data['userimage'] = userimage;
    return data;
  }
}

class Participant {
  int? userId;
  int? id;
  int? eventId;
  String? participatedUserImage;


  Participant({this.userId, this.id, this.eventId,this.participatedUserImage});

  Participant.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    id = json['id'];
    eventId = json['event_id'];
    participatedUserImage = json['participatedUserImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['id'] = id;
    data['event_id'] = eventId;
    data['participatedUserImage'] = participatedUserImage;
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