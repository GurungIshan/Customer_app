class WasteCollectionResultEntity {
  final int? requestWasteCollectionId;
  final String? submitNo;
  final String message;
  final bool success;

  const WasteCollectionResultEntity({
    this.requestWasteCollectionId,
    this.submitNo,
    required this.message,
    required this.success,
  });
}