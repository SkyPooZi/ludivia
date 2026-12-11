import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/game_status.dart';
import '../repositories/game_repository.dart';

class UpdateGameStatus {
  final GameRepository gameRepository;

  UpdateGameStatus({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({
    required int gameId,
    required GameStatus status,
  }) async {
    return await gameRepository.updateStatus(gameId, status);
  }
}
