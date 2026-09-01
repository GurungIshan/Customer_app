import 'package:mero_din_app/features/holidays/data/datasources/standard_date_local_datasource.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';

import '../../domain/repositories/standard_date_repository.dart';
import '../datasources/standard_date_remote_datasource.dart';

class StandardDateRepositoryImpl implements StandardDateRepository {
  final StandardDateRemoteDataSource remoteDataSource;
  final StandardDateLocalDatasource localDataSource;

  StandardDateRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<List<StandardDateEntity>> getStandardDates() async {
    try {
      final remoteDates = await remoteDataSource.fetchStandardDates();
      await localDataSource.cacheStandardDates(
        remoteDates.map((e) => e).toList(),
      );
      return remoteDates;
    } catch (e) {
      return await getCachedStandardDates();
    }
  }

  @override
  Future<List<StandardDateEntity>> getCachedStandardDates() async {
    final cached = await localDataSource.getCachedStandardDates();
    return cached;
  }
}
