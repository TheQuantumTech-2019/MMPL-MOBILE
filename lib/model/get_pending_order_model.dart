class GetPendingOrderModel {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  GetPendingOrderModel(
      {this.status, this.statusCode, this.message, this.data});

  GetPendingOrderModel.fromJson(Map<String, dynamic> json) {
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
  int? salesmanId;
  String? vchNo;
  int? maxVchNo;
  String? cmpId;
  String? vchDate;
  int? partyId;
  String? transportationNo;
  String? itemAmount;
  String? cgstAmount;
  String? sgstAmount;
  String? igstAmount;
  String? netAmount;
  String? roAmount;
  String? createdAt;
  String? updatedAt;
  String? customerName;

  Data(
      {this.id,
        this.datetime,
        this.salesmanId,
        this.vchNo,
        this.maxVchNo,
        this.cmpId,
        this.vchDate,
        this.partyId,
        this.transportationNo,
        this.itemAmount,
        this.cgstAmount,
        this.sgstAmount,
        this.igstAmount,
        this.netAmount,
        this.roAmount,
        this.createdAt,
        this.updatedAt,
        this.customerName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    datetime = json['datetime'];
    salesmanId = json['salesman_id'];
    vchNo = json['VchNo'];
    maxVchNo = json['max_VchNo'];
    cmpId = json['CmpId'];
    vchDate = json['VchDate'];
    partyId = json['PartyId'];
    transportationNo = json['transportation_no'];
    itemAmount = json['itemAmount'];
    cgstAmount = json['cgst_amount'];
    sgstAmount = json['sgst_amount'];
    igstAmount = json['igst_amount'];
    netAmount = json['net_amount'];
    roAmount = json['ro_amount'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    customerName = json['customer_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['datetime'] = this.datetime;
    data['salesman_id'] = this.salesmanId;
    data['VchNo'] = this.vchNo;
    data['max_VchNo'] = this.maxVchNo;
    data['CmpId'] = this.cmpId;
    data['VchDate'] = this.vchDate;
    data['PartyId'] = this.partyId;
    data['transportation_no'] = this.transportationNo;
    data['itemAmount'] = this.itemAmount;
    data['cgst_amount'] = this.cgstAmount;
    data['sgst_amount'] = this.sgstAmount;
    data['igst_amount'] = this.igstAmount;
    data['net_amount'] = this.netAmount;
    data['ro_amount'] = this.roAmount;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['customer_name'] = this.customerName;
    return data;
  }
}
