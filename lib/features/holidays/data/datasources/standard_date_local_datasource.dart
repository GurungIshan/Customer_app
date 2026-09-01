import 'package:mero_din_app/core/database/app_database.dart';
import 'package:mero_din_app/features/holidays/data/models/standard_data_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class StandardDateLocalDatasource {
  Future<void> cacheStandardDates(List<StandardDateModel> dates);
  Future<List<StandardDateModel>> getCachedStandardDates();
}

class StandardDateLocalDatasourceImpl implements StandardDateLocalDatasource {
  @override
  Future<void> cacheStandardDates(List<StandardDateModel> dates) async {
    final db = await AppDatabase.instance;
    await db.delete(StandardDateModel.tableName);
    for (final date in dates) {
      await db.insert(
        StandardDateModel.tableName,
        date.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  @override
  Future<List<StandardDateModel>> getCachedStandardDates() async {
    final db = await AppDatabase.instance;
    final maps = await db.query(StandardDateModel.tableName);
    return maps.map((map) => StandardDateModel.fromMap(map)).toList();
  }
}
