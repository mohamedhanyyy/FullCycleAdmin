class EventModel {
  String? id;
  String? name;

  EventModel({this.id, this.name});

  EventModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =   <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
