import '../../domain/entities/company_entity.dart';

class CompanyModel extends CompanyEntity {
  const CompanyModel({
    super.companyInfoID,
    super.companyName,
    super.address,
    super.phoneNo,
    super.email,
    super.fax,
    super.panNo,
    super.companyLogo,
    super.deviceInfo,
    super.allowQrSearchCustomer,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      companyInfoID: json['CompanyInfoID'],
      companyName: json['CompanyName'],
      address: json['Address'],
      phoneNo: json['PhoneNo'],
      email: json['Email'],
      fax: json['Fax'],
      panNo: json['PANNo'],
      companyLogo: json['CompanyLogo'],
      deviceInfo: json['DeviceInfo'],
      allowQrSearchCustomer: json['AllowQrSearchCustomer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CompanyInfoID': companyInfoID,
      'CompanyName': companyName,
      'Address': address,
      'PhoneNo': phoneNo,
      'Email': email,
      'Fax': fax,
      'PANNo': panNo,
      'CompanyLogo': companyLogo,
      'DeviceInfo': deviceInfo,
      'AllowQrSearchCustomer': allowQrSearchCustomer,
    };
  }
}