class WasteCollectionEntity {
  final String cardNo;
  final String fullName;
  final String contactNo;
  final String email;
  final String collectionDate;
  final String statement;
  final double latitude;
  final double longitude;
  final String cluster;
  final int ward;

  const WasteCollectionEntity({
    required this.cardNo,
    required this.fullName,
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