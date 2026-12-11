import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<NetworkException, ProfileEntity>> getProfile();

  Future<Either<NetworkException, Unit>> updateName(String name);

  Future<Either<NetworkException, Unit>> updateWeeklyTarget(int hours);

  Future<Either<NetworkException, bool>> setReminder(bool enabled);

  Future<Either<NetworkException, String>> exportCollectionCsv();
}
