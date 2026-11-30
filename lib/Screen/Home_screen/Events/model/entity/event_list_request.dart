class EventListRequest {
  String? eventList;
  String? order;
  String? page;
  String? limit;
  List<String>? event_type;
  String? strDate;
  String? endDate;
  String? search;
  String? userId;
  String? myEvent;
  String? userInterestedEvent;
  String? myinterestedevent;

  EventListRequest({this.order,this.page,this.limit,this.eventList,this.endDate,this.event_type,this.strDate,this.search,this.userId,this.myEvent,this.userInterestedEvent,this.myinterestedevent});



  EventListRequest.fromJson(Map<String, dynamic> json) {
    eventList = json["event_list"];
    order = json["order"];
    page = json["page"];
    limit= json["limit"];
    event_type = json["event_type[]"];
    strDate = json["start_date"];
    endDate = json["end_date"];
    search = json['q'];
    userId = json['user_id'];
    myEvent = json['myevent'];
    userInterestedEvent = json['userInterestedEvent'];
    myinterestedevent = json['myinterestedevent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['event_list'] = eventList;
    data["order"] = order;
    data["page"] = page;
    data["limit"] = limit;
    data["event_type[]"] = event_type;
    data["start_date"] = strDate;
    data["end_date"] = endDate;
    data["q"] = search;
    data['user_id'] = userId;
    data['myevent'] = myEvent;
    data['userInterestedEvent'] = userInterestedEvent;
    data['myinterestedevent'] = myinterestedevent;
    return data;
  }
}