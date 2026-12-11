import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/backlog_repository.dart';

class StartPlaying {
  final BacklogRepository backlogRepository;

  StartPlaying({required this.backlogRepository});

  Future<Either<NetworkException, Unit>> execute({required int gameId}) async {
    return await backlogRepository.startPlaying(gameId);
  }
}
