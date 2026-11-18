import '../entities/activity_entity.dart';

abstract class ActivityRepository {
  Future<List<ActivityEntity>> getActivities();
}