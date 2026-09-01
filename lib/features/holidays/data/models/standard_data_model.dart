import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';

class StandardDateModel extends StandardDateEntity {
  StandardDateModel({
    required super.sn,
    required super.engMonth,
    required super.engDay,
    required super.id,
    required super.date,
    required super.title,
    required super.remarks,
    required super.subtitle,
    required super.type,
  });

  /// From API JSON
  factory StandardDateModel.fromJson(Map<String, dynamic> json) {
    return StandardDateModel(
      sn: json['SN'] is int ? json['SN'] : int.parse(json['SN'].toString()),
      engMonth: json['StandardDateEngMonth'] is int
          ? json['StandardDateEngMonth']
          : int.parse(json['StandardDateEngMonth'].toString()),
      engDay: json['StandardDateEngDay'] is int
          ? json['StandardDateEngDay']
          : int.parse(json['StandardDateEngDay'].toString()),
      id: json['StandardDatesID'] is int
          ? json['StandardDatesID']
          : int.parse(json['StandardDatesID'].toString()),
      date: json['StandardDate'] ?? '',
      title: json['Title'] ?? '',
      remarks: json['Remarks'] ?? '',
      subtitle: json['SubTitle'] ?? '',
      type: json['StandardDateType'] is int
          ? json['StandardDateType']
          : int.parse(json['StandardDateType'].toString()),
    );
  }

  /// Table name
  static const tableName = 'standard_dates';

  /// SQL Table Creation
  static const createTableQuery =
      '''
    CREATE TABLE $tableName (
      StandardDatesID INTEGER PRIMARY KEY,
      SN INTEGER,
      StandardDateEngMonth INTEGER,
      StandardDateEngDay INTEGER,
      StandardDate TEXT,
      Title TEXT,
      Remarks TEXT,
      SubTitle TEXT,
      StandardDateType INTEGER
    )
  ''';

  /// From SQLite map
  factory StandardDateModel.fromMap(Map<String, dynamic> map) {
    return StandardDateModel(
      sn: map['SN'] is int ? map['SN'] : int.parse(map['SN'].toString()),
      engMonth: map['StandardDateEngMonth'] is int
          ? map['StandardDateEngMonth']
          : int.parse(map['StandardDateEngMonth'].toString()),
      engDay: map['StandardDateEngDay'] is int
          ? map['StandardDateEngDay']
          : int.parse(map['StandardDateEngDay'].toString()),
      id: map['StandardDatesID'] is int
          ? map['StandardDatesID']
          : int.parse(map['StandardDatesID'].toString()),
      date: map['StandardDate'] ?? '',
      title: map['Title'] ?? '',
      remarks: map['Remarks'] ?? '',
      subtitle: map['SubTitle'] ?? '',
      type: map['StandardDateType'] is int
          ? map['StandardDateType']
          : int.parse(map['StandardDateType'].toString()),
    );
  }

  /// To SQLite map
  Map<String, dynamic> toMap() {
    return {
      'StandardDatesID': id,
      'SN': sn,
      'StandardDateEngMonth': engMonth,
      'StandardDateEngDay': engDay,
      'StandardDate': date,
      'Title': title,
      'Remarks': remarks,
      'SubTitle': subtitle,
      'StandardDateType': type,
    };
  }
}
