import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../game/domain/entities/game_entity.dart';
import '../entities/collection_query.dart';
import '../repositories/collection_repository.dart';

class GetGames {
  final CollectionRepository collectionRepository;

  GetGames({required this.collectionRepository});

  Future<Either<NetworkException, List<GameEntity>>> execute({
    required CollectionQuery query,
  }) async {
    return await collectionRepository.getGames(query);
  }
}
