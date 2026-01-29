class LoginDetails {
  bool? status;
  int? statusCode;
  String? message;
  String? token;
  Data? data;

  LoginDetails(
      {this.status, this.statusCode, this.message, this.token, this.data});

  LoginDetails.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    token = json['token'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    data['message'] = this.message;
    data['token'] = this.token;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? companyId;
  int? postId;
  int? isSupervisor;
  Null? department;
  int? branchId;
  String? jobTitle;
  String? surname;
  String? name;
  String? userId;
  String? password;
  String? address;
  int? mobile;
  String? email;
  String? dob;
  String? doj;
  String? salarytype;
  String? salary;
  String? niNo;
  String? adderessOfBank;
  String? accountNameNoSortcode;
  String? drivingLicenceNo;
  String? emergencyContactNo;
  String? photo;
  String? notes;
  String? copiesOfStatutoryDoc;
  String? otherAttachment;
  String? resume;
  String? payReferenceNo;
  String? sex;
  String? telephone;
  String? postcode;
  String? nameOfPerson;
  String? relationshipToYou;
  String? emergencyTelephone;
  String? emergencyMobile;
  String? bankName;
  String? accountNo;
  String? accountName;
  String? sortCode;
  int? status;
  String? createdAt;
  String? deletedAt;

  Data(
      {this.id,
        this.companyId,
        this.postId,
        this.isSupervisor,
        this.department,
        this.branchId,
        this.jobTitle,
        this.surname,
        this.name,
        this.userId,
        this.password,
        this.address,
        this.mobile,
        this.email,
        this.dob,
        this.doj,
        this.salarytype,
        this.salary,
        this.niNo,
        this.adderessOfBank,
        this.accountNameNoSortcode,
        this.drivingLicenceNo,
        this.emergencyContactNo,
        this.photo,
        this.notes,
        this.copiesOfStatutoryDoc,
        this.otherAttachment,
        this.resume,
        this.payReferenceNo,
        this.sex,
        this.telephone,
        this.postcode,
        this.nameOfPerson,
        this.relationshipToYou,
        this.emergencyTelephone,
        this.emergencyMobile,
        this.bankName,
        this.accountNo,
        this.accountName,
        this.sortCode,
        this.status,
        this.createdAt,
        this.deletedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    postId = json['post_id'];
    isSupervisor = json['is_supervisor'];
    department = json['department'];
    branchId = json['branch_id'];
    jobTitle = json['job_title'];
    surname = json['surname'];
    name = json['name'];
    userId = json['user_id'];
    password = json['password'];
    address = json['address'];
    mobile = json['mobile'];
    email = json['email'];
    dob = json['dob'];
    doj = json['doj'];
    salarytype = json['salarytype'];
    salary = json['salary'];
    niNo = json['ni_no'];
    adderessOfBank = json['adderess_of_bank'];
    accountNameNoSortcode = json['account_name_no_sortcode'];
    drivingLicenceNo = json['driving_licence_no'];
    emergencyContactNo = json['emergency_contact_no'];
    photo = json['photo'];
    notes = json['notes'];
    copiesOfStatutoryDoc = json['copies_of_statutory_doc'];
    otherAttachment = json['other_attachment'];
    resume = json['resume'];
    payReferenceNo = json['pay_reference_no'];
    sex = json['sex'];
    telephone = json['telephone'];
    postcode = json['postcode'];
    nameOfPerson = json['name_of_person'];
    relationshipToYou = json['relationship_to_you'];
    emergencyTelephone = json['emergency_telephone'];
    emergencyMobile = json['emergency_mobile'];
    bankName = json['bank_name'];
    accountNo = json['account_no'];
    accountName = json['account_name'];
    sortCode = json['sort_code'];
    status = json['status'];
    createdAt = json['created_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['company_id'] = this.companyId;
    data['post_id'] = this.postId;
    data['is_supervisor'] = this.isSupervisor;
    data['department'] = this.department;
    data['branch_id'] = this.branchId;
    data['job_title'] = this.jobTitle;
    data['surname'] = this.surname;
    data['name'] = this.name;
    data['user_id'] = this.userId;
    data['password'] = this.password;
    data['address'] = this.address;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['dob'] = this.dob;
    data['doj'] = this.doj;
    data['salarytype'] = this.salarytype;
    data['salary'] = this.salary;
    data['ni_no'] = this.niNo;
    data['adderess_of_bank'] = this.adderessOfBank;
    data['account_name_no_sortcode'] = this.accountNameNoSortcode;
    data['driving_licence_no'] = this.drivingLicenceNo;
    data['emergency_contact_no'] = this.emergencyContactNo;
    data['photo'] = this.photo;
    data['notes'] = this.notes;
    data['copies_of_statutory_doc'] = this.copiesOfStatutoryDoc;
    data['other_attachment'] = this.otherAttachment;
    data['resume'] = this.resume;
    data['pay_reference_no'] = this.payReferenceNo;
    data['sex'] = this.sex;
    data['telephone'] = this.telephone;
    data['postcode'] = this.postcode;
    data['name_of_person'] = this.nameOfPerson;
    data['relationship_to_you'] = this.relationshipToYou;
    data['emergency_telephone'] = this.emergencyTelephone;
    data['emergency_mobile'] = this.emergencyMobile;
    data['bank_name'] = this.bankName;
    data['account_no'] = this.accountNo;
    data['account_name'] = this.accountName;
    data['sort_code'] = this.sortCode;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
