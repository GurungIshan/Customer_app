import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';

import '../repositories/standard_date_repository.dart';

class GetStandardDatesUseCase {
  final StandardDateRepository repository;

  GetStandardDatesUseCase(this.repository);

  Future<List<StandardDateEntity>> call() async {
    return await repository.getStandardDates();
  }
}

class GetCachedStandardDatesUseCase {
  final StandardDateRepository repository;

  GetCachedStandardDatesUseCase(this.repository);

  Future<List<StandardDateEntity>> call() async {
    return await repository.getCachedStandardDates();
  }
}
