// To parse this JSON data, do
//
//     final getOutStandingModel = getOutStandingModelFromJson(jsonString);

import 'dart:convert';

GetOutStandingModel getOutStandingModelFromJson(String str) => GetOutStandingModel.fromJson(json.decode(str));

String getOutStandingModelToJson(GetOutStandingModel data) => json.encode(data.toJson());

class GetOutStandingModel {
    bool? status;
    int? statusCode;
    String? message;
    Data? data;

    GetOutStandingModel({
        this.status,
        this.statusCode,
        this.message,
        this.data,
    });

    factory GetOutStandingModel.fromJson(Map<String, dynamic> json) => GetOutStandingModel(
        status: json["status"],
        statusCode: json["status_code"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "status_code": statusCode,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    List<Outstanding>? outstanding;
    String? pdfurl;
    String? totalAmount;

    Data({
        this.outstanding,
        this.pdfurl,
        this.totalAmount,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        outstanding: json["outstanding"] == null ? [] : List<Outstanding>.from(json["outstanding"]!.map((x) => Outstanding.fromJson(x))),
        pdfurl: json["pdfurl"],
        totalAmount: json["total_amount"],
    );

    Map<String, dynamic> toJson() => {
        "outstanding": outstanding == null ? [] : List<dynamic>.from(outstanding!.map((x) => x.toJson())),
        "pdfurl": pdfurl,
        "total_amount": totalAmount,
    };
}

class Outstanding {
    int? id;
    String? partyName;
    String? referenceNo;
    DateTime? referenceDate;
    String? openingAmount;
    String? openingAmountType;
    String? pendingAmount;
    String? pendingAmountType;
    DateTime? dueOn;

    Outstanding({
        this.id,
        this.partyName,
        this.referenceNo,
        this.referenceDate,
        this.openingAmount,
        this.openingAmountType,
        this.pendingAmount,
        this.pendingAmountType,
        this.dueOn,
    });

    factory Outstanding.fromJson(Map<String, dynamic> json) => Outstanding(
        id: json["id"],
        partyName: json["PartyName"],
        referenceNo: json["Reference_No"],
        referenceDate: json["Reference_Date"] == null ? null : DateTime.parse(json["Reference_Date"]),
        openingAmount: json["opening_amount"],
        openingAmountType: json["opening_amountType"],
        pendingAmount: json["pending_amount"],
        pendingAmountType: json["pending_amountType"],
        dueOn: json["DueOn"] == null ? null : DateTime.parse(json["DueOn"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "PartyName": partyName,
        "Reference_No": referenceNo,
        "Reference_Date": "${referenceDate!.year.toString().padLeft(4, '0')}-${referenceDate!.month.toString().padLeft(2, '0')}-${referenceDate!.day.toString().padLeft(2, '0')}",
        "opening_amount": openingAmount,
        "opening_amountType": openingAmountType,
        "pending_amount": pendingAmount,
        "pending_amountType": pendingAmountType,
        "DueOn": "${dueOn!.year.toString().padLeft(4, '0')}-${dueOn!.month.toString().padLeft(2, '0')}-${dueOn!.day.toString().padLeft(2, '0')}",
    };
}
