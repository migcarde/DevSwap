import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/app_entity.dart';

part 'app_model.freezed.dart';
part 'app_model.g.dart';

@freezed
abstract class AppModel with _$AppModel {
  const factory AppModel({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    required String name,
    @JsonKey(name: 'package_name') required String packageName,
    @JsonKey(name: 'store_url') required String storeUrl,
    @JsonKey(name: 'group_url') required String groupUrl,
    @JsonKey(name: 'tester_count') required int testerCount,
    @JsonKey(name: 'testing_start_date') required DateTime testingStartDate,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AppModel;

  factory AppModel.fromJson(Map<String, dynamic> json) =>
      _$AppModelFromJson(json);

  factory AppModel.fromEntity(AppEntity entity) => AppModel(
        id: entity.id,
        ownerId: entity.ownerId,
        name: entity.name,
        packageName: entity.packageName,
        storeUrl: entity.storeUrl,
        groupUrl: entity.groupUrl,
        testerCount: entity.testerCount,
        testingStartDate: entity.testingStartDate,
        createdAt: entity.createdAt,
      );
}

extension AppModelX on AppModel {
  AppEntity toEntity() => AppEntity(
        id: id,
        ownerId: ownerId,
        name: name,
        packageName: packageName,
        storeUrl: storeUrl,
        groupUrl: groupUrl,
        testerCount: testerCount,
        testingStartDate: testingStartDate,
        createdAt: createdAt,
      );
}
