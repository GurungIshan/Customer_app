class WasteCollectionRequestEntity {
  final String cardNo;
  final String fullname;
  final String contactNo;
  final String email;
  final String collectionDate;
  final String statement;
  final double latitude;
  final double longitude;
  final String cluster;
  final int ward;

  const WasteCollectionRequestEntity({
    required this.cardNo,
    required this.fullname,
    required this.contactNo,
    required this.email,
    required this.collectionDate,
    required this.statement,
    required this.latitude,
    required this.longitude,
    required this.cluster,
    required this.ward,
  });
}