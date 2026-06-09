class EventDetailsModel {
  Data? data;
  int? status;
  String? message;

  EventDetailsModel({this.data, this.status, this.message});

  EventDetailsModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? name;
  String? batchColor;
  int? checkInCount;

  Data({this.name, this.batchColor, this.checkInCount});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    batchColor = json['batchColor'];
    checkInCount = json['checkInCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['batchColor'] = this.batchColor;
    data['checkInCount'] = this.checkInCount;
    return data;
  }
}
