class TourExpenseList {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  TourExpenseList({this.status, this.statusCode, this.message, this.data});

  TourExpenseList.fromJson(Map<String, dynamic> json) {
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
  String? date;
  List<Expense>? expense;

  Data({this.date, this.expense});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    if (json['expense'] != null) {
      expense = <Expense>[];
      json['expense'].forEach((v) {
        expense!.add(new Expense.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    if (this.expense != null) {
      data['expense'] = this.expense!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Expense {
  String? title;
  String? amount;
  String? invoiceImage;

  Expense({this.title, this.amount, this.invoiceImage});

  Expense.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    amount = json['amount'];
    invoiceImage = json['invoice_image'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['amount'] = this.amount;
    data['invoice_image'] = this.invoiceImage;
    return data;
  }
}
