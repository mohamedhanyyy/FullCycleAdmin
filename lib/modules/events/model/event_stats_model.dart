class EventStatsModel {
  int? inNumber;
  int? outNumber;

  EventStatsModel({this.inNumber, this.outNumber});

  EventStatsModel.fromJson(Map<String, dynamic> json) {
    inNumber = json['in'];
    outNumber = json['out'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['in'] = this.inNumber;
    data['out'] = this.outNumber;
    return data;
  }
}
