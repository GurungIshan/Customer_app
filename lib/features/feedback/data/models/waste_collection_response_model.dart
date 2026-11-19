class WasteCollectionResponseModel {
  final int? requestWasteCollectionID;
  final String? submitNo;
  final String? message;
  final bool? success;

  const WasteCollectionResponseModel({
    this.requestWasteCollectionID,
    this.submitNo,
    this.message,
    this.success,
  });

  factory WasteCollectionResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    final data = json['Data'];

    return WasteCollectionResponseModel(
      requestWasteCollectionID: data?['RequestWasteCollectionID'],
      submitNo: data?['SubmitNo'],
      message: json['Message'],
      success: json['Success'],
    );
  }
}