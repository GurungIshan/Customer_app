
import 'package:mero_din_app/features/customer/domain/entities/waste_collection_result_entity.dart';

class WasteCollectionResponseModel {
  final int? requestWasteCollectionId;
  final String? submitNo;
  final String message;
  final bool success;

  const WasteCollectionResponseModel({
    this.requestWasteCollectionId,
    this.submitNo,
    required this.message,
    required this.success,
  });

  factory WasteCollectionResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    final data = json['Data'];

    return WasteCollectionResponseModel(
      requestWasteCollectionId:
          data?['RequestWasteCollectionID'],
      submitNo: data?['SubmitNo']?.toString(),
      message: json['Message']?.toString() ?? 'Request submitted',
      success: json['Success'] == true,
    );
  }

  WasteCollectionResultEntity toEntity() {
    return WasteCollectionResultEntity(
      requestWasteCollectionId: requestWasteCollectionId,
      submitNo: submitNo,
      message: message,
      success: success,
    );
  }
}