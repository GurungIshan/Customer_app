import 'package:mero_din_app/features/welcome_screen/domain/repositories/activity_repo.dart';

import '../../domain/entities/activity_entity.dart';
import '../datasources/activity_remote_datasource.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remoteDataSource;

  ActivityRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ActivityEntity>> getActivities() async {
    return await remoteDataSource.getActivities();
  }
}
