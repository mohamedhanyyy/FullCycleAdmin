class EventDetailsModel {
  String? name;
  String? postion;
  String? zone;

  EventDetailsModel({this.name, this.postion, this.zone});

  EventDetailsModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    postion = json['postion'];
    zone = json['zone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['postion'] = postion;
    data['zone'] = zone;
    return data;
  }
}
