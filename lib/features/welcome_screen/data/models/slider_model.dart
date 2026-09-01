class SliderModel {
  final int id;
  final String imageUrl;
  final String title;
  final String subTitle;
  final String validFrom;
  final String validTo;
  final int orderKey;
  final int status;
  final String clientCode;

  SliderModel({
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

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: json['dashboardSliderID'] ?? 0,
      imageUrl: json['picLocation'] ?? '',
      title: json['title'] ?? '',
      subTitle: json['subTitle'] ?? '',
      validFrom: json['validFrom'] ?? '',
      validTo: json['validTo'] ?? '',
      orderKey: json['orderKey'] ?? 0,
      status: json['status'] ?? 0,
      clientCode: json['clientCode'] ?? '',
    );
  }
}
