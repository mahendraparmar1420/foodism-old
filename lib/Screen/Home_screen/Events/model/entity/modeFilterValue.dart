class ModeFilterValue{

  String? name;
  String? value;

  ModeFilterValue({required this.name,required this.value});

  ModeFilterValue.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    return data;
  }

}