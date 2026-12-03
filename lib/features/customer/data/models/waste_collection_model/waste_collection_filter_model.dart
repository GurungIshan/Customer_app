
import 'package:mero_din_app/features/customer/domain/entities/waste_collection_filter_entity.dart';

class WasteCollectionFilterModel {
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

  const WasteCollectionFilterModel({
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

  factory WasteCollectionFilterModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return WasteCollectionFilterModel(
      requestWasteCollectionId:
          (json['RequestWasteCollectionID'] as num?)?.toInt(),
      cardNo: json['CardNo']?.toString(),
      fullName: json['Fullname']?.toString(),
      contactNo: json['ContactNo']?.toString(),
      email: json['Email']?.toString(),
      collectionDate: json['CollectionDate']?.toString(),
      statement: json['Statement']?.toString(),
      createdDate: json['CreatedDate']?.toString(),
      latitude: (json['Latitude'] as num?)?.toDouble(),
      longitude: (json['Longitude'] as num?)?.toDouble(),
      status: (json['Status'] as num?)?.toInt(),
      submitNo: json['SubmitNo']?.toString(),
    );
  }

  WasteCollectionFilterEntity toEntity() {
    return WasteCollectionFilterEntity(
      requestWasteCollectionId: requestWasteCollectionId,
      cardNo: cardNo,
      fullName: fullName,
      contactNo: contactNo,
      email: email,
      collectionDate: collectionDate,
      statement: statement,
      createdDate: createdDate,
      latitude: latitude,
      longitude: longitude,
      status: status,
      submitNo: submitNo,
    );
  }
}