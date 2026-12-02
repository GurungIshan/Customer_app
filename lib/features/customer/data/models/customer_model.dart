import '../../domain/entities/customer_entity.dart';

class CustomerModel extends CustomerEntity {
  const CustomerModel({
    required super.customerId,
    required super.fullName,
    required super.cardNo,
    required super.address,
    required super.branch,
    required super.streetAddress,
    required super.houseNo,
    required super.phoneNo,
    required super.dateOfJoin,
    required super.imageName,
    required super.active,
    required super.ward,
    required super.areaCode,
    required super.entryMethod,
    required super.normalPaymentAmount,
    required super.customerCategoryType,
    required super.mobileNo,
    required super.email,
    required super.oldDues,
    required super.status,
    required super.billingStartYear,
    required super.billingStartMonth,
    required super.oldNormalPaymentAmount,
    required super.recommendBy,
    required super.latitude,
    required super.longitude,
    required super.vatNo,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      customerId: json['CustomerId'] ?? 0,
      fullName: json['FullName'] ?? '',
      cardNo: json['CardNo'] ?? '',
      address: json['Address'] ?? '',
      branch: json['Branch'] ?? '',
      streetAddress: json['StreetAddress'] ?? '',
      houseNo: json['HouseNo'] ?? '',
      phoneNo: json['PhoneNo'] ?? '',
      dateOfJoin: json['DateOfJoin'] ?? '',
      imageName: json['ImageName'] ?? '',
      active: json['Active'] ?? false,
      ward: json['Ward']?.toString() ?? '',
      areaCode: json['AreaCode'] ?? '',
      entryMethod: json['EntryMethod'] ?? '',
      normalPaymentAmount:
          (json['NormalPaymentAmount'] as num?)?.toDouble() ?? 0,
      customerCategoryType: json['CustomerCategoryType'] ?? '',
      mobileNo: json['MobileNo'] ?? '',
      email: json['Email'] ?? '',
      oldDues: (json['OldDues'] as num?)?.toDouble() ?? 0,
      status: json['Status'] ?? 0,
      billingStartYear: json['BillingStartYear'] ?? 0,
      billingStartMonth: json['BillingStartMonth'] ?? 0,
      oldNormalPaymentAmount:
          (json['OldNormalPaymentAmount'] as num?)?.toDouble() ?? 0,
      recommendBy: json['RecommendBy'],
      latitude: (json['Latitude'] as num?)?.toDouble() ?? 0,
      longitude: (json['Longitude'] as num?)?.toDouble() ?? 0,
      vatNo: json['VatNo'] ?? '',
    );
  }
}