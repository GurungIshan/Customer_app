class ActivityEntity {
  final int activityInfoId;
  final String title;
  final String description;
  final String validFrom;
  final String validTo;
  final String thumbnailPicUrl;
  final String coverPicUrl;
  final int orderKey;
  final int status;

  const ActivityEntity({
    required this.activityInfoId,
    required this.title,
    required this.description,
    required this.validFrom,
    required this.validTo,
    required this.thumbnailPicUrl,
    required this.coverPicUrl,
    required this.orderKey,
    required this.status,
  });
}