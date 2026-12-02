import '../../domain/entities/waste_request_entity.dart';

class WasteRequestModel extends WasteRequestEntity {
  const WasteRequestModel({
    super.requestWasteCollectionID,
    super.cardNo,
    super.fullName,
    super.contactNo,
    super.email,
    super.collectionDate,
    super.statement,
    super.createdDate,
    super.latitude,
    super.longitude,
    super.status,
    super.submitNo,
  });

  factory WasteRequestModel.fromJson(Map<String, dynamic> json) {
    return WasteRequestModel(
      requestWasteCollectionID: json['RequestWasteCollectionID'],
      cardNo: json['CardNo'],
      fullName: json['Fullname'],
      contactNo: json['ContactNo'],
      email: json['Email'],
      collectionDate: json['CollectionDate'],
      statement: json['Statement'],
      createdDate: json['CreatedDate'],
      latitude: (json['Latitude'] as num?)?.toDouble(),
      longitude: (json['Longitude'] as num?)?.toDouble(),
      status: json['Status'],
      submitNo: json['SubmitNo'],
    );
  }
}