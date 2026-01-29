class GetAttendeceDetails {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  GetAttendeceDetails({this.status, this.statusCode, this.message, this.data});

  GetAttendeceDetails.fromJson(Map<String, dynamic> json) {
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
  String? datetime;
  int? empId;
  String? workIn;
  String? workOut;
  Null? guest;
  Null? purpose;
  Null? contact;
  Null? inLatitude;
  Null? inLongitude;
  Null? inAddress;
  Null? outLatitude;
  Null? outLongitude;
  Null? outAddress;
  String? duration;

  Data(
      {this.id,
        this.datetime,
        this.empId,
        this.workIn,
        this.workOut,
        this.guest,
        this.purpose,
        this.contact,
        this.inLatitude,
        this.inLongitude,
        this.inAddress,
        this.outLatitude,
        this.outLongitude,
        this.outAddress,
        this.duration});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    datetime = json['datetime'];
    empId = json['emp_id'];
    workIn = json['work_in'];
    workOut = json['work_out'];
    guest = json['guest'];
    purpose = json['purpose'];
    contact = json['contact'];
    inLatitude = json['in_latitude'];
    inLongitude = json['in_longitude'];
    inAddress = json['in_address'];
    outLatitude = json['out_latitude'];
    outLongitude = json['out_longitude'];
    outAddress = json['out_address'];
    duration = json['duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['datetime'] = this.datetime;
    data['emp_id'] = this.empId;
    data['work_in'] = this.workIn;
    data['work_out'] = this.workOut;
    data['guest'] = this.guest;
    data['purpose'] = this.purpose;
    data['contact'] = this.contact;
    data['in_latitude'] = this.inLatitude;
    data['in_longitude'] = this.inLongitude;
    data['in_address'] = this.inAddress;
    data['out_latitude'] = this.outLatitude;
    data['out_longitude'] = this.outLongitude;
    data['out_address'] = this.outAddress;
    data['duration'] = this.duration;
    return data;
  }
}
