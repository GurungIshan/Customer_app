import '../../domain/entities/slider_entity.dart';

class SliderModel extends SliderEntity {
  const SliderModel({
    required super.id,
    required super.imageUrl,
    required super.title,
    required super.subTitle,
    required super.validFrom,
    required super.validTo,
    required super.orderKey,
    required super.status,
    required super.clientCode,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: (json['dashboardSliderID'] as num?)?.toInt() ?? 0,
      imageUrl: json['picLocation']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subTitle: json['subTitle']?.toString() ?? '',
      validFrom: json['validFrom']?.toString() ?? '',
      validTo: json['validTo']?.toString() ?? '',
      orderKey: (json['orderKey'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt() ?? 0,
      clientCode: json['clientCode']?.toString() ?? '',
    );
  }
}
