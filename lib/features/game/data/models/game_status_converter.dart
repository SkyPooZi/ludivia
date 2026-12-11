import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/game_status.dart';

class GameStatusConverter implements JsonConverter<GameStatus, String?> {
  const GameStatusConverter();

  @override
  GameStatus fromJson(String? json) => GameStatus.fromDb(json);

  @override
  String toJson(GameStatus object) => object.dbValue;
}
