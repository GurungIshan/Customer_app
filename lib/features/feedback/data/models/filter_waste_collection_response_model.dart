import '../../domain/entities/waste_collection_entity.dart';

class FilterWasteCollectionResponseModel {
  final List<WasteCollectionModel> data;
  final String? message;
  final bool? success;

  const FilterWasteCollectionResponseModel({
    required this.data,
    this.message,
    this.success,
  });

  factory FilterWasteCollectionResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return FilterWasteCollectionResponseModel(
      data: (json['Data'] as List? ?? [])
          .map(
            (item) => WasteCollectionModel.fromJson(item),
          )
          .toList(),
      message: json['Message'],
      success: json['Success'],
    );
  }
}

class WasteCollectionModel extends WasteCollectionEntity {
  const WasteCollectionModel({
    super.requestWasteCollectionID,
    super.cardNo,
    super.fullname,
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

  factory WasteCollectionModel.fromJson(Map<String, dynamic> json) {
    return WasteCollectionModel(
      requestWasteCollectionID: json['RequestWasteCollectionID'],
      cardNo: json['CardNo'],
      fullname: json['Fullname'],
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