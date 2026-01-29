class MyCartList {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  MyCartList({this.status, this.statusCode, this.message, this.data});

  MyCartList.fromJson(Map<String, dynamic> json) {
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
  String? date;
  int? customerId;
  int? salesId;
  int? productId;
  int? qty;
  String? narration;
  String? productPrice;
  String? productName;

  Data(
      {this.id,
        this.date,
        this.customerId,
        this.salesId,
        this.productId,
        this.qty,
        this.narration,
        this.productPrice,
        this.productName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    customerId = json['customer_id'];
    salesId = json['sales_id'];
    productId = json['product_id'];
    qty = json['qty'];
    narration = json['narration'];
    productPrice = json['product_price'];
    productName = json['product_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['customer_id'] = this.customerId;
    data['sales_id'] = this.salesId;
    data['product_id'] = this.productId;
    data['qty'] = this.qty;
    data['narration'] = this.narration;
    data['product_price'] = this.productPrice;
    data['product_name'] = this.productName;
    return data;
  }
}
