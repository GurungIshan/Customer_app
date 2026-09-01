import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';

abstract class StandardDateRepository {
  Future<List<StandardDateEntity>> getStandardDates();
  Future<List<StandardDateEntity>> getCachedStandardDates();
}
