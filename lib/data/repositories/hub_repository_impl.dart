import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/logger/app_logger.dart';
import '../../core/enums/mission_status.dart';
import '../../domain/entities/app_entity.dart';
import '../../domain/entities/mission_entity.dart';
import '../../domain/repositories/hub_repository.dart';
import '../models/app_model.dart';
import '../models/mission_model.dart';

class HubRepositoryImpl implements HubRepository {
  final SupabaseClient _supabase;

  HubRepositoryImpl({SupabaseClient? supabase})
    : _supabase = supabase ?? Supabase.instance.client;

  @override
  Future<List<AppEntity>> getUserApps(String userId) async {
    try {
      AppLogger.d('Fetching apps for user: $userId');
      final response = await _supabase
          .from('apps')
          .select()
          .eq('owner_id', userId)
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data
          .map((json) => AppModel.fromJson(json as Map<String, dynamic>).toEntity())
          .toList();
    } catch (e, stackTrace) {
      AppLogger.e('Error fetching user apps', e, stackTrace);
      throw Exception('Error fetching user apps: $e');
    }
  }

  @override
  Future<List<MissionEntity>> getOngoingMissions(String userId) async {
    try {
      AppLogger.d('Fetching ongoing missions for user: $userId');
      // We join with apps table to get the app name
      final response = await _supabase
          .from('missions')
          .select('*, apps(name)')
          .eq('user_id', userId)
          .eq('status', MissionStatus.pending.value)
          .order('deadline_at', ascending: true);

      final List<dynamic> data = response as List<dynamic>;
      return data
          .map((json) => MissionModel.fromJson(json as Map<String, dynamic>).toEntity())
          .toList();
    } catch (e, stackTrace) {
      AppLogger.e('Error fetching ongoing missions', e, stackTrace);
      throw Exception('Error fetching ongoing missions: $e');
    }
  }
}
