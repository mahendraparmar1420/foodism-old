class TreatSingleResponse {
  bool? success;
  TreatData? data;

  TreatSingleResponse({this.success, this.data});

  TreatSingleResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? TreatData.fromJson(json['data']) : null;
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

class TreatData {
  int? id;
  int? userId;
  String? description;
  String? coverPhoto;
  String? title;
  String? treatType;
  String? treatCategory;
  String? location;
  int? status;
  String? createdAt;
  String? updatedAt;
  List<TreatStep>? treatStep;
  TreatReaction? treatReaction;
  CreatedBy? createdBy;
  List<String>? reaction;
  int? treatViewCount;
  Count? count;
  List<TreatSteps>? treatSteps;

  TreatData(
      {this.id,
      this.userId,
      this.description,
      this.coverPhoto,
      this.title,
      this.treatType,
      this.treatCategory,
      this.location,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.treatStep,
      this.treatReaction,
      this.createdBy,
      this.reaction,
      this.treatViewCount,
      this.count,
      this.treatSteps});

  TreatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    description = json['description'];
    coverPhoto = json['cover_photo'];
    title = json['title'];
    treatType = json['treat_type'];
    treatCategory = json['treat_category'];
    location = json['location'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['treatStep'] != null) {
      treatStep = <TreatStep>[];
      json['treatStep'].forEach((v) {
        treatStep!.add(TreatStep.fromJson(v));
      });
    }
    treatReaction = json['treatReaction'] != null
        ? TreatReaction.fromJson(json['treatReaction'])
        : null;
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    reaction = json['reaction'].cast<String>();
    treatViewCount = json['treatViewCount'];
    count = json['count'] != null ? Count.fromJson(json['count']) : null;
    if (json['treat_steps'] != null) {
      treatSteps = <TreatSteps>[];
      json['treat_steps'].forEach((v) {
        treatSteps!.add(TreatSteps.fromJson(v));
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
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (treatStep != null) {
      data['treatStep'] = treatStep!.map((v) => v.toJson()).toList();
    }
    if (treatReaction != null) {
      data['treatReaction'] = treatReaction!.toJson();
    }
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    data['reaction'] = reaction;
    data['treatViewCount'] = treatViewCount;
    if (count != null) {
      data['count'] = count!.toJson();
    }
    if (treatSteps != null) {
      data['treat_steps'] = treatSteps!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TreatStep {
  String? file;
  String? description;
  String? type;
  int? treatId;

  TreatStep({this.file, this.description, this.type, this.treatId});

  TreatStep.fromJson(Map<String, dynamic> json) {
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

class TreatReaction {
  String? reaction;
  int? treatId;

  TreatReaction({this.reaction, this.treatId});

  TreatReaction.fromJson(Map<String, dynamic> json) {
    reaction = json['reaction'];
    treatId = json['treat_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reaction'] = reaction;
    data['treat_id'] = treatId;
    return data;
  }
}

class CreatedBy {
  int? id;
  String? name;
  List<Images>? images;

  CreatedBy({this.id, this.name, this.images});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? imagePath;
  int? frontUsersId;

  Images({this.imagePath, this.frontUsersId});

  Images.fromJson(Map<String, dynamic> json) {
    imagePath = json['image_path'];
    frontUsersId = json['front_users_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image_path'] = imagePath;
    data['front_users_id'] = frontUsersId;
    return data;
  }
}

class Count {
  int? reactionCount;

  Count({this.reactionCount});

  Count.fromJson(Map<String, dynamic> json) {
    reactionCount = json['reactionCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reactionCount'] = reactionCount;
    return data;
  }
}

class TreatSteps {
  String? file;
  String? description;
  String? type;

  TreatSteps({this.file, this.description, this.type});

  TreatSteps.fromJson(Map<String, dynamic> json) {
    file = json['file'];
    description = json['description'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['file'] = file;
    data['description'] = description;
    data['type'] = type;
    return data;
  }
}
