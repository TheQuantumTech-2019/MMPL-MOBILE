class TourItemAndDateModel {
  bool? status;
  int? statusCode;
  String? message;
  Data? data;

  TourItemAndDateModel({this.status, this.statusCode, this.message, this.data});

  TourItemAndDateModel.fromJson(Map<String, dynamic> json) {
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
  List<TourType>? tourType;
  String? tourDate;

  Data({this.tourType, this.tourDate});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['tour_type'] != null) {
      tourType = <TourType>[];
      json['tour_type'].forEach((v) {
        tourType!.add(new TourType.fromJson(v));
      });
    }
    tourDate = json['tour_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.tourType != null) {
      data['tour_type'] = this.tourType!.map((v) => v.toJson()).toList();
    }
    data['tour_date'] = this.tourDate;
    return data;
  }
}

class TourType {
  int? id;
  String? itemName;
  int? status;

  TourType({this.id, this.itemName, this.status});

  TourType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    itemName = json['itemName'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['itemName'] = this.itemName;
    data['status'] = this.status;
    return data;
  }
}
