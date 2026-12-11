import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/backup_user_entity.dart';
import '../../../../../domain/usecases/backup_data.dart';
import '../../../../../domain/usecases/get_backup_status.dart';
import '../../../../../domain/usecases/register_backup.dart';
import '../../../../../domain/usecases/restore_data.dart';
import '../../../../../domain/usecases/sign_in_backup.dart';
import '../../../../../domain/usecases/sign_out_backup.dart';

part 'backup_event.dart';

part 'backup_state.dart';

part 'backup_bloc.freezed.dart';

class BackupBloc extends Bloc<BackupEvent, BackupState> {
  final GetBackupStatus getBackupStatus;
  final SignInBackup signInBackup;
  final RegisterBackup registerBackup;
  final SignOutBackup signOutBackup;
  final BackupData backupData;
  final RestoreData restoreData;

  BackupBloc({
    required this.getBackupStatus,
    required this.signInBackup,
    required this.registerBackup,
    required this.signOutBackup,
    required this.backupData,
    required this.restoreData,
  }) : super(const BackupInitial()) {
    on<StartedBackupEvent>((event, emit) async {
      emit(const BackupLoading());
      final result = await getBackupStatus.execute();
      result.fold(
        (failure) => emit(BackupError(failure: failure)),
        (status) => emit(
          BackupLoaded(
            available: status.available,
            user: status.user,
            lastBackupAt: status.lastBackupAt,
          ),
        ),
      );
    });

    on<SignInSubmittedBackupEvent>((event, emit) async {
      await _auth(
        emit,
        () =>
            signInBackup.execute(email: event.email, password: event.password),
      );
    });

    on<RegisterSubmittedBackupEvent>((event, emit) async {
      await _auth(
        emit,
        () => registerBackup.execute(
          email: event.email,
          password: event.password,
        ),
      );
    });

    on<SignOutPressedBackupEvent>((event, emit) async {
      final current = state;
      if (current is! BackupLoaded) return;
      final result = await signOutBackup.execute();
      result.fold(
        (failure) => emit(_feedback(current, failure.message, isError: true)),
        (_) => emit(current.copyWith(user: null, errorMessage: null)),
      );
    });

    on<UploadPressedBackupEvent>((event, emit) async {
      final current = state;
      if (current is! BackupLoaded) return;
      emit(current.copyWith(busy: BackupBusy.uploading));
      final result = await backupData.execute();
      final idle = current.copyWith(busy: BackupBusy.none);
      result.fold(
        (failure) => emit(_feedback(idle, failure.message, isError: true)),
        (r) => emit(
          _feedback(
            idle.copyWith(lastBackupAt: r.at),
            '${r.gameCount} game & ${r.sessionCount} sesi berhasil dicadangkan',
          ),
        ),
      );
    });

    on<RestorePressedBackupEvent>((event, emit) async {
      final current = state;
      if (current is! BackupLoaded) return;
      emit(current.copyWith(busy: BackupBusy.restoring));
      final result = await restoreData.execute();
      final idle = current.copyWith(busy: BackupBusy.none);
      result.fold(
        (failure) => emit(_feedback(idle, failure.message, isError: true)),
        (r) => emit(
          _feedback(
            idle,
            '${r.gameCount} game & ${r.sessionCount} sesi dipulihkan',
          ),
        ),
      );
    });
  }

  BackupLoaded _feedback(
    BackupLoaded base,
    String message, {
    bool isError = false,
  }) {
    return base.copyWith(
      feedback: message,
      feedbackIsError: isError,
      feedbackId: base.feedbackId + 1,
    );
  }

  Future<void> _auth(
    Emitter<BackupState> emit,
    Future<Either<NetworkException, BackupUserEntity>> Function() action,
  ) async {
    final current = state;
    if (current is! BackupLoaded) return;
    emit(current.copyWith(busy: BackupBusy.auth, errorMessage: null));
    final result = await action();
    result.fold(
      (failure) => emit(
        current.copyWith(busy: BackupBusy.none, errorMessage: failure.message),
      ),
      (user) => emit(current.copyWith(busy: BackupBusy.none, user: user)),
    );
  }
}
