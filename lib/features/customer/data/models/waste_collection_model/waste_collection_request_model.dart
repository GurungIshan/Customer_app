
import 'package:mero_din_app/features/customer/domain/entities/waste_collection_entity.dart';

class WasteCollectionRequestModel {
  final String cardNo;
  final String fullName;
  final String contactNo;
  final String email;
  final String collectionDate;
  final String statement;
  final double latitude;
  final double longitude;
  final int ward;

  const WasteCollectionRequestModel({
    required this.cardNo,
    required this.fullName,
    required this.contactNo,
    required this.email,
    required this.collectionDate,
    required this.statement,
    required this.latitude,
    required this.longitude,
    required this.ward,
  });

  factory WasteCollectionRequestModel.fromEntity(
    WasteCollectionEntity entity,
  ) {
    return WasteCollectionRequestModel(
      cardNo: entity.cardNo,
      fullName: entity.fullName,
      contactNo: entity.contactNo,
      email: entity.email,
      collectionDate: entity.collectionDate,
      statement: entity.statement,
      latitude: entity.latitude,
      longitude: entity.longitude,
      ward: entity.ward,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "RequestWasteCollectionID": 0,
      "CardNo": cardNo,
      "Fullname": fullName,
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