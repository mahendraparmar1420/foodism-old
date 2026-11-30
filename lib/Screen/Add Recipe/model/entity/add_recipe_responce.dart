class AddRecipeResponse {
  bool? success;
  AddRecipeData? data;
  bool? fail;
  String? message;
  AddRecipeResponse({this.success, this.data,this.message,this.fail});

  AddRecipeResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new AddRecipeData.fromJson(json['data']) : null;
    fail = json['fail'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['fail'] = this.fail;
    data['message'] = this.message;
    return data;
  }
}

class AddRecipeData {
  String? name;
  String? slug;
  String? dietCategory;
  String? portionQty;
  String? portionType;
  String? cuisineType;
  String? dishType;
  String? notes;
  String? recipeType;
  String? status;
  String? ipAddress;
  int? userId;
  String? coverPhoto;
  String? createdAt;
  String? updatedAt;
  int? id;

  AddRecipeData(
      {this.name,
        this.slug,
        this.dietCategory,
        this.portionQty,
        this.portionType,
        this.cuisineType,
        this.dishType,
        this.notes,
        this.recipeType,
        this.status,
        this.ipAddress,
        this.userId,
        this.coverPhoto,
        this.createdAt,
        this.updatedAt,
        this.id});

  AddRecipeData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    slug = json['slug'];
    dietCategory = json['diet_category'];
    portionQty = json['portion_qty'];
    portionType = json['portion_type'];
    cuisineType = json['cuisine_type'];
    dishType = json['dish_type'];
    notes = json['notes'];
    recipeType = json['recipe_type'];
    status = json['status'];
    ipAddress = json['ip_address'];
    userId = json['user_id'];
    coverPhoto = json['cover_photo'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['slug'] = this.slug;
    data['diet_category'] = this.dietCategory;
    data['portion_qty'] = this.portionQty;
    data['portion_type'] = this.portionType;
    data['cuisine_type'] = this.cuisineType;
    data['dish_type'] = this.dishType;
    data['notes'] = this.notes;
    data['recipe_type'] = this.recipeType;
    data['status'] = this.status;
    data['ip_address'] = this.ipAddress;
    data['user_id'] = this.userId;
    data['cover_photo'] = this.coverPhoto;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['id'] = this.id;
    return data;
  }
}
