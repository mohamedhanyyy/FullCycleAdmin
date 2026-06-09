class UserModel {
  UserData? data;
  int? status;
  String? message;

  UserModel({this.data, this.status, this.message});

  UserModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new UserData.fromJson(json['data']) : null;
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

class UserData {
  String? refreshTokenId;
  String? authToken;

  UserData({this.refreshTokenId, this.authToken});

  UserData.fromJson(Map<String, dynamic> json) {
    refreshTokenId = json['refreshTokenId'];
    authToken = json['authToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['refreshTokenId'] = this.refreshTokenId;
    data['authToken'] = this.authToken;
    return data;
  }
}
