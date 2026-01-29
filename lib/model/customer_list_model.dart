class CustomerListModel {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  CustomerListModel({this.status, this.statusCode, this.message, this.data});

  CustomerListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? email;
  int? mobile;
  String? address;
  String? panNo;
  String? gstNo;

  Data(
      {this.id,
        this.name,
        this.email,
        this.mobile,
        this.address,
        this.panNo,
        this.gstNo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    mobile = json['mobile'];
    address = json['address'];
    panNo = json['pan_no'];
    gstNo = json['gst_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile'] = this.mobile;
    data['address'] = this.address;
    data['pan_no'] = this.panNo;
    data['gst_no'] = this.gstNo;
    return data;
  }
}
