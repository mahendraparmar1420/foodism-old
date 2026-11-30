class TreatListResponse {
  bool? success;
  List<TreatListData>? data;
  Meta? meta;

  TreatListResponse({this.success, this.data, this.meta});

  TreatListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <TreatListData>[];
      json['data'].forEach((v) {
        data!.add(TreatListData.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class TreatListData {
  int? id;
  int? userId;
  String? description;
  String? coverPhoto;
  String? title;
  String? treatType;
  String? treatCategory;
  String? location;
  String? createdAt;
  String? updatedAt;
  String? reaction;
  TreatListCreatedBy? createdBy;
  List<String>? reactions;
  int? treatViewCount;
  List<Userimage>? userimage;
  VideoDetails? videoDetails;
  List<BookmarkedTreat>? bookmarkedTreat;

  TreatListData({
    this.id,
    this.userId,
    this.description,
    this.coverPhoto,
    this.title,
    this.treatType,
    this.treatCategory,
    this.location,
    this.createdAt,
    this.updatedAt,
    this.reaction,
    this.createdBy,
    this.reactions,
    this.treatViewCount,
    this.userimage,
    this.videoDetails,
    this.bookmarkedTreat,
  });

  TreatListData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    description = json['description'];
    coverPhoto = json['cover_photo'];
    title = json['title'];
    treatType = json['treat_type'];
    treatCategory = json['treat_category'];
    location = json['location'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reaction = json['reaction'];
    createdBy = json['createdBy'] != null
        ? TreatListCreatedBy.fromJson(json['createdBy'])
        : null;
    reactions = json['reactions'].cast<String>();
    treatViewCount = json['treatViewCount'];
    if (json['userimage'] != null) {
      userimage = <Userimage>[];
      json['userimage'].forEach((v) {
        userimage!.add(Userimage.fromJson(v));
      });
    }
    videoDetails = json['video_details'] != null
        ? VideoDetails.fromJson(json['video_details'])
        : null;
    if (json['BookmarkedTreat'] != null) {
      bookmarkedTreat = <BookmarkedTreat>[];
      json['BookmarkedTreat'].forEach((v) {
        bookmarkedTreat!.add(BookmarkedTreat.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['description'] = description;
    data['cover_photo'] = coverPhoto;
    data['title'] = title;
    data['treat_type'] = treatType;
    data['treat_category'] = treatCategory;
    data['location'] = location;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['reaction'] = reaction;
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    data['reactions'] = reactions;
    data['treatViewCount'] = treatViewCount;
    if (userimage != null) {
      data['userimage'] = userimage!.map((v) => v.toJson()).toList();
    }
    if (videoDetails != null) {
      data['video_details'] = videoDetails!.toJson();
    }
    if (bookmarkedTreat != null) {
      data['BookmarkedTreat'] =
          bookmarkedTreat!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TreatListCreatedBy {
  int? id;
  String? name;

  TreatListCreatedBy({this.id, this.name});

  TreatListCreatedBy.fromJson(Map<String, dynamic> json) {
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

class Userimage {
  int? id;
  String? imagePath;
  String? useCase;
  String? createdAt;
  int? frontUsersId;

  Userimage(
      {this.id,
      this.imagePath,
      this.useCase,
      this.createdAt,
      this.frontUsersId});

  Userimage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imagePath = json['image_path'];
    useCase = json['use_case'];
    createdAt = json['created_at'];
    frontUsersId = json['front_users_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['image_path'] = imagePath;
    data['use_case'] = useCase;
    data['created_at'] = createdAt;
    data['front_users_id'] = frontUsersId;
    return data;
  }
}

class VideoDetails {
  String? file;
  String? description;
  String? type;
  int? treatId;

  VideoDetails({this.file, this.description, this.type, this.treatId});

  VideoDetails.fromJson(Map<String, dynamic> json) {
    file = json['file'];
    description = json['description'];
    type = json['type'];
    treatId = json['treat_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['file'] = file;
    data['description'] = description;
    data['type'] = type;
    data['treat_id'] = treatId;
    return data;
  }
}

class BookmarkedTreat {
  int? id;
  String? slug;

  // Null? name;

  BookmarkedTreat({this.id, this.slug});

  BookmarkedTreat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slug = json['slug'];
    // name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['slug'] = slug;
    // data['name'] = this.name;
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
