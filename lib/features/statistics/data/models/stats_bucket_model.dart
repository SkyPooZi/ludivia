import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/statistics_entity.dart';

part 'stats_bucket_model.freezed.dart';

part 'stats_bucket_model.g.dart';

@freezed
abstract class StatsBucketModel with _$StatsBucketModel {
  const StatsBucketModel._();

  const factory StatsBucketModel({
    required DateTime start,
    @Default(0) int minutes,
  }) = _StatsBucketModel;

  factory StatsBucketModel.fromJson(Map<String, dynamic> json) =>
      _$StatsBucketModelFromJson(json);

  StatsBucket toEntity() => StatsBucket(start: start, minutes: minutes);

  factory StatsBucketModel.fromEntity(StatsBucket e) =>
      StatsBucketModel(start: e.start, minutes: e.minutes);

  static List<StatsBucketModel> fromJsonList(List data) => data
      .map(
        (e) => StatsBucketModel.fromJson(Map<String, dynamic>.from(e as Map)),
      )
      .toList();
}
