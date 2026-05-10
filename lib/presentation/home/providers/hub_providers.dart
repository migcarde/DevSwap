import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../data/repositories/hub_repository_impl.dart';
import '../../../domain/entities/app_entity.dart';
import '../../../domain/entities/mission_entity.dart';
import '../../../domain/usecases/get_ongoing_missions_usecase.dart';
import '../../../domain/usecases/get_user_apps_usecase.dart';
import '../../auth/providers/auth_provider.dart';

part 'hub_providers.g.dart';

@riverpod
HubRepositoryImpl hubRepository(Ref ref) {
  return HubRepositoryImpl();
}

@riverpod
GetUserAppsUseCase getUserAppsUseCase(Ref ref) {
  final repository = ref.watch(hubRepositoryProvider);
  return GetUserAppsUseCase(repository);
}

@riverpod
GetOngoingMissionsUseCase getOngoingMissionsUseCase(Ref ref) {
  final repository = ref.watch(hubRepositoryProvider);
  return GetOngoingMissionsUseCase(repository);
}

@riverpod
Future<List<AppEntity>> userApps(Ref ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.value;
  if (user == null) return [];

  final useCase = ref.watch(getUserAppsUseCaseProvider);
  return useCase(user.id);
}

@riverpod
Future<List<MissionEntity>> ongoingMissions(Ref ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.value;
  if (user == null) return [];

  final useCase = ref.watch(getOngoingMissionsUseCaseProvider);
  return useCase(user.id);
}
