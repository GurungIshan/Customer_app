class PriorityModel {
  final int key;
  final String value;

  PriorityModel({
    required this.key,
    required this.value,
  });

  factory PriorityModel.fromJson(Map<String, dynamic> json) {
    return PriorityModel(
      key: json['key'],
      value: json['value'],
    );
  }
}
