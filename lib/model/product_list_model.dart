class ProductListModel {
  bool? status;
  int? statusCode;
  String? message;
  List<Dataproduct>? data;

  ProductListModel({this.status, this.statusCode, this.message, this.data});

  ProductListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Dataproduct>[];
      json['data'].forEach((v) {
        data!.add(new Dataproduct.fromJson(v));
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

class Dataproduct {
  int? id;
  String? name;
  String? hsncode;
  String? price;
  String? gst;
  String? image;
  int? status;

  Dataproduct(
      {this.id,
        this.name,
        this.hsncode,
        this.price,
        this.gst,
        this.image,
        this.status});

  Dataproduct.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    hsncode = json['hsncode'];
    price = json['price'];
    gst = json['gst'];
    image = json['image'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['hsncode'] = this.hsncode;
    data['price'] = this.price;
    data['gst'] = this.gst;
    data['image'] = this.image;
    data['status'] = this.status;
    return data;
  }
}
