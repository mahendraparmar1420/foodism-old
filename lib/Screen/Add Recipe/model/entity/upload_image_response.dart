class uploadImageResponse {
  bool? success;
  UploadImageData? data;

  uploadImageResponse({this.success, this.data});

  uploadImageResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? new UploadImageData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class UploadImageData {
  String? uploadURL;
  String? key;

  UploadImageData({this.uploadURL, this.key});

  UploadImageData.fromJson(Map<String, dynamic> json) {
    uploadURL = json['uploadURL'];
    key = json['Key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uploadURL'] = this.uploadURL;
    data['Key'] = this.key;
    return data;
  }
}
