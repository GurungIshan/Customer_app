class CompanyEntity {
  final int? companyInfoID;
  final String? companyName;
  final String? address;
  final String? phoneNo;
  final String? mobileNo;
  final String? email;
  final String? fax;
  final String? panNo;
  final String? companyLogo;
  final String? deviceInfo;
  final bool? allowQrSearchCustomer;

  const CompanyEntity({
    this.companyInfoID,
    this.companyName,
    this.address,
    this.phoneNo,
    this.mobileNo,
    this.email,
    this.fax,
    this.panNo,
    this.companyLogo,
    this.deviceInfo,
    this.allowQrSearchCustomer,
  });
}
