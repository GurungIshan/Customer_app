class CustomerLoginEntity {
  final String cardNo;
  final String mobileNo;
  final String clientID;
  final String grantType;
  final String deviceID;
  final String fcmToken;

  CustomerLoginEntity({
    required this.cardNo,
    required this.mobileNo,
    required this.clientID,
    required this.grantType,
    required this.deviceID,
    required this.fcmToken,
  });
}