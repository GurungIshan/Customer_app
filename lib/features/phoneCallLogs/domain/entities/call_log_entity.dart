class PhoneCallLogEntity {
  final String number;
  final String? name;
  final int duration;
  final DateTime timestamp;
  final String type;

  PhoneCallLogEntity({
    required this.number,
    this.name,
    required this.duration,
    required this.timestamp,
    required this.type,
  });
}
