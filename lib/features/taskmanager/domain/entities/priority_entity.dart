class PriorityEntity {
  final int key;       
  final String value; 

  const PriorityEntity({
    required this.key,
    required this.value,
  });

  factory PriorityEntity.fromJson(Map<String, dynamic> json) {
    return PriorityEntity(
      key: json['key'],
      value: json['value'],
    );
  }
}