// class FLPEligibilityResponse {
//   bool? success;
//   List<FLP_Eligibility>? data;
//
//   FLPEligibilityResponse({this.success, this.data});
//
//   FLPEligibilityResponse.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     if (json['data'] != null) {
//       data = <FLP_Eligibility>[];
//       json['data'].forEach((v) {
//         data!.add(new FLP_Eligibility.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class FLP_Eligibility {
//   String? id;
//   String? title;
//   String? description;
//   int? requiredCount;
//   int? totalCount;
//   int? completedPercentage;
//
//   FLP_Eligibility(
//       {this.id,
//         this.title,
//         this.description,
//         this.requiredCount,
//         this.totalCount,
//         this.completedPercentage});
//
//   FLP_Eligibility.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     title = json['title'];
//     description = json['description'];
//     requiredCount = json['required_count'];
//     totalCount = json['total_count'];
//     completedPercentage = json['completed_percentage'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['title'] = this.title;
//     data['description'] = this.description;
//     data['required_count'] = this.requiredCount;
//     data['total_count'] = this.totalCount;
//     data['completed_percentage'] = this.completedPercentage;
//     return data;
//   }
// }


class FLPEligibilityResponse {
  bool? success;
  List<FLP_Eligibility>? data;

  FLPEligibilityResponse({this.success, this.data});

  FLPEligibilityResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <FLP_Eligibility>[];
      json['data'].forEach((v) {
        data!.add(new FLP_Eligibility.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FLP_Eligibility {
  String? id;
  String? title;
  String? description;
  int? requiredCount;
  int? totalCount;
  dynamic completedPercentage;

  FLP_Eligibility(
      {this.id,
        this.title,
        this.description,
        this.requiredCount,
        this.totalCount,
        this.completedPercentage});

  FLP_Eligibility.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    requiredCount = json['required_count'];
    totalCount = json['total_count'];
    completedPercentage = json['completed_percentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['required_count'] = this.requiredCount;
    data['total_count'] = this.totalCount;
    data['completed_percentage'] = this.completedPercentage;
    return data;
  }
}

