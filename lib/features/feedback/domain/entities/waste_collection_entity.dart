class WasteCollectionEntity {
  final int? requestWasteCollectionID;
  final String? cardNo;
  final String? fullname;
  final String? contactNo;
  final String? email;
  final String? collectionDate;
  final String? statement;
  final String? createdDate;
  final double? latitude;
  final double? longitude;
  final int? status;
  final String? submitNo;

  const WasteCollectionEntity({
    this.requestWasteCollectionID,
    this.cardNo,
    this.fullname,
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