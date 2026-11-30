import 'package:dio/dio.dart';

class MyImageUpdateRequest {
  String? flag;
  MultipartFile? image;

  MyImageUpdateRequest({this.flag, this.image});

  MyImageUpdateRequest.fromJson(Map<String, dynamic> json) {
    flag = json['flag'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['flag'] = flag;
    data['image'] = image;
    return data;
  }
}
