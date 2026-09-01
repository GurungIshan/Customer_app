class EmployeeModel {
  final int employeeID;
  final String empCode;
  final String fullName;
  final String? phoneNo;
  final String? mobileNo;
  final String? email;
  final String? dateOfJoin;
  final String? photo;
  final int? createdBy;
  final String? createdDate;
  final int? modifiedBy;
  final String? modifiedDate;
  final double? basicSalary;
  final bool isEnrolledInPF;
  final int? taxType;
  final int? gender;
  final double citAmount;
  final double gradeAmount;
  final int? designationID;
  final String? joinDate;
  final String? resignDate;
  final String? ppan;
  final String? citizenshipNo;
  final String? bankAccNo;
  final String? fileUpload;
  final String? ssfCodeNo;
  final double ssfAmount;
  final String? clientCode;

  EmployeeModel({
    required this.employeeID,
    required this.empCode,
    required this.fullName,
    this.phoneNo,
    this.mobileNo,
    this.email,
    this.dateOfJoin,
    this.photo,
    this.createdBy,
    this.createdDate,
    this.modifiedBy,
    this.modifiedDate,
    this.basicSalary,
    required this.isEnrolledInPF,
    this.taxType,
    this.gender,
    required this.citAmount,
    required this.gradeAmount,
    this.designationID,
    this.joinDate,
    this.resignDate,
    this.ppan,
    this.citizenshipNo,
    this.bankAccNo,
    this.fileUpload,
    this.ssfCodeNo,
    required this.ssfAmount,
    this.clientCode,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      employeeID: json['employeeID'] ?? 0,
      empCode: json['empCode'] ?? '',
      fullName: json['fullName'] ?? '',
      phoneNo: json['phoneNo'],
      mobileNo: json['mobileNo'],
      email: json['email'],
      dateOfJoin: json['dateOfJoin'],
      photo: json['photo'],
      createdBy: json['createdBy'],
      createdDate: json['createdDate'],
      modifiedBy: json['modifiedBy'],
      modifiedDate: json['modifiedDate'],
      basicSalary: (json['basicSalary'] as num?)?.toDouble(),
      isEnrolledInPF: json['isEnrolledInPF'] ?? false,
      taxType: json['taxType'],
      gender: json['gender'],
      citAmount: (json['citAmount'] as num?)?.toDouble() ?? 0,
      gradeAmount: (json['gradeAmount'] as num?)?.toDouble() ?? 0,
      designationID: json['designationID'],
      joinDate: json['joinDate'],
      resignDate: json['resignDate'],
      ppan: json['ppan'],
      citizenshipNo: json['citizenshipNo'],
      bankAccNo: json['bankAccNo'],
      fileUpload: json['fileUpload'],
      ssfCodeNo: json['ssfCodeNo'],
      ssfAmount: (json['ssfAmount'] as num?)?.toDouble() ?? 0,
      clientCode: json['clientCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'employeeID': employeeID,
      'empCode': empCode,
      'fullName': fullName,
      'phoneNo': phoneNo,
      'mobileNo': mobileNo,
      'email': email,
      'dateOfJoin': dateOfJoin,
      'photo': photo,
      'createdBy': createdBy,
      'createdDate': createdDate,
      'modifiedBy': modifiedBy,
      'modifiedDate': modifiedDate,
      'basicSalary': basicSalary,
      'isEnrolledInPF': isEnrolledInPF,
      'taxType': taxType,
      'gender': gender,
      'citAmount': citAmount,
      'gradeAmount': gradeAmount,
      'designationID': designationID,
      'joinDate': joinDate,
      'resignDate': resignDate,
      'ppan': ppan,
      'citizenshipNo': citizenshipNo,
      'bankAccNo': bankAccNo,
      'fileUpload': fileUpload,
      'ssfCodeNo': ssfCodeNo,
      'ssfAmount': ssfAmount,
      'clientCode': clientCode,
    };
  }
}