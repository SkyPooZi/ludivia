import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/helper/validate_helper.dart';
import '../repositories/game_repository.dart';

class SaveRating {
  final GameRepository gameRepository;

  SaveRating({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({
    required int gameId,
    int? rating,
    String? review,
  }) async {
    if (rating != null && !ValidateHelper.isValidRating(rating)) {
      return Left(
        NetworkException(message: 'Rating hanya bernilai 1 sampai 5'),
      );
    }
    final text = review?.trim();
    return await gameRepository.saveRating(
      gameId,
      rating,
      (text == null || text.isEmpty) ? null : text,
    );
  }
}
