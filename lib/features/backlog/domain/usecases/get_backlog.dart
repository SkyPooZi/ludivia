import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backlog_entity.dart';
import '../repositories/backlog_repository.dart';

class GetBacklog {
  final BacklogRepository backlogRepository;

  GetBacklog({required this.backlogRepository});

  Future<Either<NetworkException, BacklogEntity>> execute({
    int? currentPickId,
    bool shuffle = false,
  }) async {
    return await backlogRepository.getBacklog(
      BacklogParams(currentPickId: currentPickId, shuffle: shuffle),
    );
  }
}
