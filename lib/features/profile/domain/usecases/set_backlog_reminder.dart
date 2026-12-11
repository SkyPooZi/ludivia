import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/profile_repository.dart';

class SetBacklogReminder {
  final ProfileRepository profileRepository;

  SetBacklogReminder({required this.profileRepository});

  Future<Either<NetworkException, bool>> execute({
    required bool enabled,
  }) async {
    return await profileRepository.setReminder(enabled);
  }
}
