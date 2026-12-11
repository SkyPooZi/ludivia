import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/profile_repository.dart';

class ExportCollectionCsv {
  final ProfileRepository profileRepository;

  ExportCollectionCsv({required this.profileRepository});

  Future<Either<NetworkException, String>> execute() async {
    return await profileRepository.exportCollectionCsv();
  }
}
