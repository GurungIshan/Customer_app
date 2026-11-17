class SliderEntity {
  final int id;
  final String imageUrl;
  final String title;
  final String subTitle;
  final String validFrom;
  final String validTo;
  final int orderKey;
  final int status;
  final String clientCode;

  const SliderEntity({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.subTitle,
    required this.validFrom,
    required this.validTo,
    required this.orderKey,
    required this.status,
    required this.clientCode,
  });
}
