/// File Name : recipe_suggestion_request.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Recipe Suggestion Request

class SuggestionRequest {
  String? search;
  String? page;
  String? limit;


  SuggestionRequest(
      {
        this.search,
        this.page,
        this.limit,
      });

  SuggestionRequest.fromJson(Map<String, dynamic> json) {
    search = json['q'];
    page = json['page'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['q'] = search;
    data['page']= page;
    data['limit'] = limit;
    return data;
  }
}
