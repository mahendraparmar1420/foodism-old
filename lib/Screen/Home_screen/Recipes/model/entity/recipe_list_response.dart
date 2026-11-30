class RecipeListResponse {
  bool? success;
  List<RecipeList>? data;
  Meta? meta;

  RecipeListResponse({this.success, this.data, this.meta});

  RecipeListResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <RecipeList>[];
      json['data'].forEach((v) {
        data!.add(new RecipeList.fromJson(v));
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

class RecipeList {
  int? following;
  int? id;
  int? userId;
  String? userName;
  String? name;
  String? slug;
  String? coverPhoto;
  int? dietCategory;
  int? cuisineType;
  int? dishType;
  String? recipeType;
  int? status;
  // Null? publishedDate;
  String? language;
  String? createdAt;
  int? cookingTime;
  int? recipeIngredientCount;
  int? recipeStepCount;
  int? iMadeItCount;
  int? reactionCount;
  // Null? reaction;
  String? reaction;
  CreatedBy? createdBy;
  List<String>? reactions;
  int? recipeViewCount;
  List<UserImageList>? userImage;

  RecipeList(
      {this.following,
        this.id,
        this.userId,
        this.userName,
        this.name,
        this.slug,
        this.coverPhoto,
        this.dietCategory,
        this.cuisineType,
        this.dishType,
        this.recipeType,
        this.status,
        // this.publishedDate,
        this.language,
        this.createdAt,
        this.cookingTime,
        this.recipeIngredientCount,
        this.recipeStepCount,
        this.iMadeItCount,
        this.reactionCount,
        this.reaction,
        this.createdBy,
        this.reactions,
        this.recipeViewCount,
      this.userImage});

  RecipeList.fromJson(Map<String, dynamic> json) {
    following = json['following'];
    id = json['id'];
    userId = json['user_id'];
    userName = json['user_name'];
    name = json['name'];
    slug = json['slug'];
    coverPhoto = json['cover_photo'];
    dietCategory = json['diet_category'];
    cuisineType = json['cuisine_type'];
    dishType = json['dish_type'];
    recipeType = json['recipe_type'];
    status = json['status'];
    // publishedDate = json['published_date'];
    language = json['language'];
    createdAt = json['created_at'];
    cookingTime = json['cookingTime'];
    recipeIngredientCount = json['recipeIngredientCount'];
    recipeStepCount = json['recipeStepCount'];
    iMadeItCount = json['iMadeItCount'];
    reactionCount = json['reactionCount'];
    reaction = json['reaction'];
    createdBy = json['createdBy'] != null
        ? new CreatedBy.fromJson(json['createdBy'])
        : null;
    reactions = json['reactions'].cast<String>();
    recipeViewCount = json['recipeViewCount'];
    if (json['userimage'] != null) {
      userImage = <UserImageList>[];
      json['userimage'].forEach((v) {
        userImage!.add(new UserImageList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['following'] = this.following;
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['user_name'] = this.userName;
    data['name'] = this.name;
    data['slug'] = this.slug;
    data['cover_photo'] = this.coverPhoto;
    data['diet_category'] = this.dietCategory;
    data['cuisine_type'] = this.cuisineType;
    data['dish_type'] = this.dishType;
    data['recipe_type'] = this.recipeType;
    data['status'] = this.status;
    // data['published_date'] = this.publishedDate;
    data['language'] = this.language;
    data['created_at'] = this.createdAt;
    data['cookingTime'] = this.cookingTime;
    data['recipeIngredientCount'] = this.recipeIngredientCount;
    data['recipeStepCount'] = this.recipeStepCount;
    data['iMadeItCount'] = this.iMadeItCount;
    data['reactionCount'] = this.reactionCount;
    data['reaction'] = this.reaction;
    if (this.createdBy != null) {
      data['createdBy'] = this.createdBy!.toJson();
    }
    data['reactions'] = this.reactions;
    data['recipeViewCount'] = this.recipeViewCount;
    if (this.userImage != null) {
      data['userimage'] = this.userImage!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


class UserImageList {
  int? id;
  String? imagePath;
  String? useCase;
  String? createdAt;
  int? frontUsersId;

  UserImageList(
      {this.id,
        this.imagePath,
        this.useCase,
        this.createdAt,
        this.frontUsersId});

  UserImageList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imagePath = json['image_path'];
    useCase = json['use_case'];
    createdAt = json['created_at'];
    frontUsersId = json['front_users_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image_path'] = this.imagePath;
    data['use_case'] = this.useCase;
    data['created_at'] = this.createdAt;
    data['front_users_id'] = this.frontUsersId;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['per_page'] = this.perPage;
    data['current_page'] = this.currentPage;
    data['last_page'] = this.lastPage;
    data['first_page'] = this.firstPage;
    data['first_page_url'] = this.firstPageUrl;
    data['last_page_url'] = this.lastPageUrl;
    data['next_page_url'] = this.nextPageUrl;
    data['previous_page_url'] = this.previousPageUrl;
    return data;
  }
}
