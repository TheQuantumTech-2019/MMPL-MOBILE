class ListOfLeave {
  bool? status;
  int? statusCode;
  String? message;
  List<Data>? data;

  ListOfLeave({this.status, this.statusCode, this.message, this.data});

  ListOfLeave.fromJson(Map<String, dynamic> json) {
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
  int? supervisorId;
  int? empId;
  String? startDate;
  String? endDate;
  String? reason;
  int? status;
  int? leaveType;
  int? halfDay;
  int? compensationType;
  Null? compensationDate;
  Null? leaveDate;
  String? amount;
  Null? approvedDate;

  Data(
      {this.id,
        this.supervisorId,
        this.empId,
        this.startDate,
        this.endDate,
        this.reason,
        this.status,
        this.leaveType,
        this.halfDay,
        this.compensationType,
        this.compensationDate,
        this.leaveDate,
        this.amount,
        this.approvedDate});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    supervisorId = json['supervisor_id'];
    empId = json['emp_id'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    reason = json['reason'];
    status = json['status'];
    leaveType = json['leave_type'];
    halfDay = json['half_day'];
    compensationType = json['compensation_type'];
    compensationDate = json['compensation_date'];
    leaveDate = json['leave_date'];
    amount = json['amount'];
    approvedDate = json['approved_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['supervisor_id'] = this.supervisorId;
    data['emp_id'] = this.empId;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['reason'] = this.reason;
    data['status'] = this.status;
    data['leave_type'] = this.leaveType;
    data['half_day'] = this.halfDay;
    data['compensation_type'] = this.compensationType;
    data['compensation_date'] = this.compensationDate;
    data['leave_date'] = this.leaveDate;
    data['amount'] = this.amount;
    data['approved_date'] = this.approvedDate;
    return data;
  }
}
