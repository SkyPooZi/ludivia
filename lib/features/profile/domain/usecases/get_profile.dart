import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class GetProfile {
  final ProfileRepository profileRepository;

  GetProfile({required this.profileRepository});

  Future<Either<NetworkException, ProfileEntity>> execute() async {
    return await profileRepository.getProfile();
  }
}
