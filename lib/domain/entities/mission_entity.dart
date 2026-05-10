import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/mission_status.dart';

part 'mission_entity.freezed.dart';

@freezed
abstract class MissionEntity with _$MissionEntity {
  const factory MissionEntity({
    required String id,
    required String userId,
    required String appId,
    required MissionStatus status,
    required DateTime assignedAt,
    DateTime? completedAt,
    required DateTime deadlineAt,
    String? appName, // Helper field for UI
  }) = _MissionEntity;
}
