part of 'backup_bloc.dart';

enum BackupBusy { none, auth, uploading, restoring }

@freezed
abstract class BackupState with _$BackupState {
  const factory BackupState.initial() = BackupInitial;

  const factory BackupState.loading() = BackupLoading;

  const factory BackupState.error({required NetworkException failure}) =
      BackupError;

  const factory BackupState.loaded({
    @Default(false) bool available,
    BackupUserEntity? user,
    DateTime? lastBackupAt,
    @Default(BackupBusy.none) BackupBusy busy,
    String? feedback,
    @Default(false) bool feedbackIsError,
    @Default(0) int feedbackId,

    String? errorMessage,
  }) = BackupLoaded;
}
