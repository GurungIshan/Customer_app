import '../../domain/entities/waste_collection_request_entity.dart';

class WasteCollectionRequestModel extends WasteCollectionRequestEntity {
  const WasteCollectionRequestModel({
    required super.cardNo,
    required super.fullname,
    required super.contactNo,
    required super.email,
    required super.collectionDate,
    required super.statement,
    required super.latitude,
    required super.longitude,
    required super.cluster,
    required super.ward,
  });

  factory WasteCollectionRequestModel.fromEntity(
    WasteCollectionRequestEntity entity,
  ) {
    return WasteCollectionRequestModel(
      cardNo: entity.cardNo,
      fullname: entity.fullname,
      contactNo: entity.contactNo,
      email: entity.email,
      collectionDate: entity.collectionDate,
      statement: entity.statement,
      latitude: entity.latitude,
      longitude: entity.longitude,
      cluster: entity.cluster,
      ward: entity.ward,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "RequestWasteCollectionID": 0,
      "CardNo": cardNo,
      "Fullname": fullname,
      "ContactNo": contactNo,
      "Email": email,
      "CollectionDate": collectionDate,
      "Statement": statement,
      "CreatedDate": DateTime.now().toIso8601String(),
      "Latitude": latitude,
      "Longitude": longitude,
      "Status": 0,
      "SubmitNo": "",
      "Ward": ward,
    };
  }
}