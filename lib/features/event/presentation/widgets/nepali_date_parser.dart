import 'package:nepali_utils/nepali_utils.dart';

NepaliDateTime parseNepaliDate(String date) {
  // Expecting format: "yyyy/MM/dd"
  final parts = date.split('/');
  if (parts.length != 3) throw FormatException('Invalid date format');

  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final day = int.parse(parts[2]);

  return NepaliDateTime(year, month, day);
}
