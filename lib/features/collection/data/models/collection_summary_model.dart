import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../game/domain/entities/game_status.dart';
import '../../domain/entities/collection_summary_entity.dart';

part 'collection_summary_model.freezed.dart';

part 'collection_summary_model.g.dart';

@freezed
abstract class CollectionSummaryModel with _$CollectionSummaryModel {
  const CollectionSummaryModel._();

  const factory CollectionSummaryModel({
    @JsonKey(name: 'total_games') @Default(0) int totalGames,
    @JsonKey(name: 'total_minutes') @Default(0) int totalMinutes,

    @JsonKey(name: 'count_by_status')
    @Default(<String, int>{})
    Map<String, int> countByStatus,
  }) = _CollectionSummaryModel;

  factory CollectionSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CollectionSummaryModelFromJson(json);

  CollectionSummaryEntity toEntity() => CollectionSummaryEntity(
    totalGames: totalGames,
    totalMinutes: totalMinutes,
    countByStatus: {
      for (final e in countByStatus.entries) GameStatus.fromDb(e.key): e.value,
    },
  );

  factory CollectionSummaryModel.fromEntity(CollectionSummaryEntity e) =>
      CollectionSummaryModel(
        totalGames: e.totalGames,
        totalMinutes: e.totalMinutes,
        countByStatus: {
          for (final x in e.countByStatus.entries) x.key.dbValue: x.value,
        },
      );
}
