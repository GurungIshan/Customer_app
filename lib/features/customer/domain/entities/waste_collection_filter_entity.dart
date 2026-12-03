class WasteCollectionFilterEntity {
  final int? requestWasteCollectionId;
  final String? cardNo;
  final String? fullName;
  final String? contactNo;
  final String? email;
  final String? collectionDate;
  final String? statement;
  final String? createdDate;
  final double? latitude;
  final double? longitude;
  final int? status;
  final String? submitNo;

  const WasteCollectionFilterEntity({
    this.requestWasteCollectionId,
    this.cardNo,
    this.fullName,
    this.contactNo,
    this.email,
    this.collectionDate,
    this.statement,
    this.createdDate,
    this.latitude,
    this.longitude,
    this.status,
    this.submitNo,
  });
}