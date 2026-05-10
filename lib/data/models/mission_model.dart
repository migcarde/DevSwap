import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/mission_status.dart';
import '../../domain/entities/mission_entity.dart';

part 'mission_model.freezed.dart';
part 'mission_model.g.dart';

@freezed
abstract class MissionModel with _$MissionModel {
  const factory MissionModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'app_id') required String appId,
    required String status,
    @JsonKey(name: 'assigned_at') required DateTime assignedAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'deadline_at') required DateTime deadlineAt,
    @JsonKey(name: 'apps') Map<String, dynamic>? appData, // Join with apps table
  }) = _MissionModel;

  factory MissionModel.fromJson(Map<String, dynamic> json) =>
      _$MissionModelFromJson(json);
}

extension MissionModelX on MissionModel {
  MissionEntity toEntity() {
    return MissionEntity(
      id: id,
      userId: userId,
      appId: appId,
      status: MissionStatus.fromString(status),
      assignedAt: assignedAt,
      completedAt: completedAt,
      deadlineAt: deadlineAt,
      appName: appData?['name'] as String?,
    );
  }
}
