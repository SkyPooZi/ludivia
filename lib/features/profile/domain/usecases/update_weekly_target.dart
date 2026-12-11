import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/profile_repository.dart';

class UpdateWeeklyTarget {
  final ProfileRepository profileRepository;

  UpdateWeeklyTarget({required this.profileRepository});

  Future<Either<NetworkException, Unit>> execute({required int hours}) async {
    if (hours < 1 || hours > 100) {
      return Left(NetworkException(message: 'Target harus 1 sampai 100 jam'));
    }
    return await profileRepository.updateWeeklyTarget(hours);
  }
}
