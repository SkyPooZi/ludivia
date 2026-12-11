import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/helper/validate_helper.dart';
import '../entities/game_entity.dart';
import '../repositories/game_repository.dart';

class UpdateGame {
  final GameRepository gameRepository;

  UpdateGame({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({
    required GameEntity game,
  }) async {
    if (game.id == null) {
      return Left(NetworkException(message: 'Game tidak ditemukan.'));
    }
    final error = ValidateHelper.game(
      title: game.title,
      platform: game.platform,
      progress: game.progress,
      price: game.price,
      currentChapter: game.currentChapter,
      totalChapters: game.totalChapters,
    );
    if (error != null) return Left(NetworkException(message: error));
    return await gameRepository.updateGame(game);
  }
}
