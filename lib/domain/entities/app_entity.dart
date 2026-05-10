import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_entity.freezed.dart';

@freezed
abstract class AppEntity with _$AppEntity {
  const factory AppEntity({
    required String id,
    required String ownerId,
    required String name,
    required String packageName,
    required String storeUrl,
    required String groupUrl,
    required int testerCount,
    required DateTime testingStartDate,
    required DateTime createdAt,
  }) = _AppEntity;
}
