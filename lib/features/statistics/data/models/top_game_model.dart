import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/statistics_entity.dart';

part 'top_game_model.freezed.dart';

part 'top_game_model.g.dart';

@freezed
abstract class TopGameModel with _$TopGameModel {
  const TopGameModel._();

  const factory TopGameModel({
    @JsonKey(name: 'game_id') required int gameId,
    required String title,
    @Default(0) int minutes,
  }) = _TopGameModel;

  factory TopGameModel.fromJson(Map<String, dynamic> json) =>
      _$TopGameModelFromJson(json);

  TopGameEntity toEntity() =>
      TopGameEntity(gameId: gameId, title: title, minutes: minutes);

  factory TopGameModel.fromEntity(TopGameEntity e) =>
      TopGameModel(gameId: e.gameId, title: e.title, minutes: e.minutes);

  static List<TopGameModel> fromJsonList(List data) => data
      .map((e) => TopGameModel.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();
}
