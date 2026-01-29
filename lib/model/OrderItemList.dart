class PendingOrderItemList {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  PendingOrderItemList({this.status, this.statusCode, this.message, this.data});

  PendingOrderItemList.fromJson(Map<String, dynamic> json) {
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
  String? datetime;
  int? orderId;
  int? itemId;
  int? qty;
  String? rate;
  String? narration;
  String? amount;
  String? gstPer;
  String? gstAmount;
  String? netAmount;
  String? createdAt;
  String? updatedAt;
  String? pendQty;
  String? productName;
  String? itemcodeNo;

  Data(
      {this.id,
        this.datetime,
        this.orderId,
        this.itemId,
        this.qty,
        this.rate,
        this.narration,
        this.amount,
        this.gstPer,
        this.gstAmount,
        this.netAmount,
        this.createdAt,
        this.updatedAt,
        this.pendQty,
        this.productName,
        this.itemcodeNo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    datetime = json['datetime'];
    orderId = json['order_id'];
    itemId = json['item_id'];
    qty = json['Qty'];
    rate = json['Rate'];
    narration = json['narration'];
    amount = json['Amount'];
    gstPer = json['gst_per'];
    gstAmount = json['gst_amount'];
    netAmount = json['net_amount'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pendQty = json['pend_qty'];
    productName = json['product_name'];
    itemcodeNo = json['itemcode_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['datetime'] = this.datetime;
    data['order_id'] = this.orderId;
    data['item_id'] = this.itemId;
    data['Qty'] = this.qty;
    data['Rate'] = this.rate;
    data['narration'] = this.narration;
    data['Amount'] = this.amount;
    data['gst_per'] = this.gstPer;
    data['gst_amount'] = this.gstAmount;
    data['net_amount'] = this.netAmount;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['pend_qty'] = this.pendQty;
    data['product_name'] = this.productName;
    data['itemcode_no'] = this.itemcodeNo;
    return data;
  }
}
