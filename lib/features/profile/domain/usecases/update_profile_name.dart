import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileName {
  final ProfileRepository profileRepository;

  UpdateProfileName({required this.profileRepository});

  Future<Either<NetworkException, Unit>> execute({required String name}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return Left(NetworkException(message: 'Nama tidak boleh kosong'));
    }
    return await profileRepository.updateName(trimmed);
  }
}
