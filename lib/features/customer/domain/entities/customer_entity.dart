class CustomerEntity {
  final int customerId;
  final String fullName;
  final String cardNo;
  final String address;
  final String branch;
  final String streetAddress;
  final String houseNo;
  final String phoneNo;
  final String dateOfJoin;
  final String imageName;
  final bool active;
  final String ward;
  final String areaCode;
  final String entryMethod;
  final double normalPaymentAmount;
  final String customerCategoryType;
  final String mobileNo;
  final String email;
  final double oldDues;
  final int status;
  final int billingStartYear;
  final int billingStartMonth;
  final double oldNormalPaymentAmount;
  final dynamic recommendBy;
  final double latitude;
  final double longitude;
  final String vatNo;

  const CustomerEntity({
    required this.customerId,
    required this.fullName,
    required this.cardNo,
    required this.address,
    required this.branch,
    required this.streetAddress,
    required this.houseNo,
    required this.phoneNo,
    required this.dateOfJoin,
    required this.imageName,
    required this.active,
    required this.ward,
    required this.areaCode,
    required this.entryMethod,
    required this.normalPaymentAmount,
    required this.customerCategoryType,
    required this.mobileNo,
    required this.email,
    required this.oldDues,
    required this.status,
    required this.billingStartYear,
    required this.billingStartMonth,
    required this.oldNormalPaymentAmount,
    required this.recommendBy,
    required this.latitude,
    required this.longitude,
    required this.vatNo,
  });
}