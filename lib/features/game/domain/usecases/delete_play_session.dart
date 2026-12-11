import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/game_repository.dart';

class DeletePlaySession {
  final GameRepository gameRepository;

  DeletePlaySession({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({
    required int sessionId,
  }) async {
    return await gameRepository.deleteSession(sessionId);
  }
}
