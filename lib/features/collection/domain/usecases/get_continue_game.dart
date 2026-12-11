import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../game/domain/entities/game_entity.dart';
import '../repositories/collection_repository.dart';

class GetContinueGame {
  final CollectionRepository collectionRepository;

  GetContinueGame({required this.collectionRepository});

  Future<Either<NetworkException, GameEntity?>> execute() async {
    return await collectionRepository.getContinueGame();
  }
}
