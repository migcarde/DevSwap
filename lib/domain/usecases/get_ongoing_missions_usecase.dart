import '../entities/mission_entity.dart';
import '../repositories/hub_repository.dart';

class GetOngoingMissionsUseCase {
  final HubRepository _repository;

  GetOngoingMissionsUseCase(this._repository);

  Future<List<MissionEntity>> call(String userId) {
    return _repository.getOngoingMissions(userId);
  }
}
