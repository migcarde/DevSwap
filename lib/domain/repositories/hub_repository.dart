import '../entities/app_entity.dart';
import '../entities/mission_entity.dart';

abstract class HubRepository {
  Future<List<AppEntity>> getUserApps(String userId);
  Future<List<MissionEntity>> getOngoingMissions(String userId);
}
