import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/game_entity.dart';
import '../repositories/game_repository.dart';

class GetGame {
  final GameRepository gameRepository;

  GetGame({required this.gameRepository});

  Future<Either<NetworkException, GameEntity>> execute({
    required int id,
  }) async {
    return await gameRepository.getGame(id);
  }
}
