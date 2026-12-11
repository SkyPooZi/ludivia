import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/play_session_entity.dart';
import '../repositories/game_repository.dart';

class GetPlaySessions {
  final GameRepository gameRepository;

  GetPlaySessions({required this.gameRepository});

  Future<Either<NetworkException, List<PlaySessionEntity>>> execute({
    required int gameId,
  }) async {
    return await gameRepository.getSessions(gameId);
  }
}
