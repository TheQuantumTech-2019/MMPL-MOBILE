class ProfileModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  ProfileModel({this.status, this.statusCode, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? surname;
  String? name;
  String? userId;
  int? mobile;
  String? email;
  int? status;

  Data(
      {this.id,
        this.surname,
        this.name,
        this.userId,
        this.mobile,
        this.email,
        this.status});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    surname = json['surname'];
    name = json['name'];
    userId = json['user_id'];
    mobile = json['mobile'];
    email = json['email'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['surname'] = this.surname;
    data['name'] = this.name;
    data['user_id'] = this.userId;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['status'] = this.status;
    return data;
  }
}
