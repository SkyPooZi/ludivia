import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/game_repository.dart';

class DeleteGame {
  final GameRepository gameRepository;

  DeleteGame({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({required int id}) async {
    return await gameRepository.deleteGame(id);
  }
}
