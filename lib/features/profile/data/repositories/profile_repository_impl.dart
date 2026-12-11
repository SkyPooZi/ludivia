import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/notification/notification_service.dart';
import '../../../../core/notification/notification_service_impl.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/local/profile_local_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileLocalDataSource profileLocalDataSource;
  final NotificationService _notifications;

  ProfileRepositoryImpl({
    required this.profileLocalDataSource,
    NotificationService? notificationService,
  }) : _notifications = notificationService ?? NotificationServiceImpl();

  Future<Either<NetworkException, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(NetworkException(message: 'Operasi gagal: $e'));
    }
  }

  @override
  Future<Either<NetworkException, ProfileEntity>> getProfile() =>
      _guard(() async {
        final ProfileModel model = await profileLocalDataSource.getProfile();
        final ProfileEntity entity = model.toEntity();
        return entity;
      });

  @override
  Future<Either<NetworkException, Unit>> updateName(String name) =>
      _guard(() async {
        await profileLocalDataSource.setName(name);
        return unit;
      });

  @override
  Future<Either<NetworkException, Unit>> updateWeeklyTarget(int hours) =>
      _guard(() async {
        await profileLocalDataSource.setWeeklyTarget(hours);
        return unit;
      });

  @override
  Future<Either<NetworkException, bool>> setReminder(bool enabled) =>
      _guard(() async {
        if (!enabled) {
          await _notifications.cancelBacklogReminder();
          await profileLocalDataSource.setReminderEnabled(false);
          return false;
        }
        final scheduled = await _notifications.scheduleWeeklyBacklogReminder();
        await profileLocalDataSource.setReminderEnabled(scheduled);
        return scheduled;
      });

  @override
  Future<Either<NetworkException, String>> exportCollectionCsv() =>
      _guard(() => profileLocalDataSource.exportCsv());
}
