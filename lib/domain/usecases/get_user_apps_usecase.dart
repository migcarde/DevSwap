import '../entities/app_entity.dart';
import '../repositories/hub_repository.dart';

class GetUserAppsUseCase {
  final HubRepository _repository;

  GetUserAppsUseCase(this._repository);

  Future<List<AppEntity>> call(String userId) {
    return _repository.getUserApps(userId);
  }
}
