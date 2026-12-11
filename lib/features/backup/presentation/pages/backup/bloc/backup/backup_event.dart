part of 'backup_bloc.dart';

@freezed
abstract class BackupEvent with _$BackupEvent {
  const factory BackupEvent.started() = StartedBackupEvent;

  const factory BackupEvent.signInSubmitted(String email, String password) =
      SignInSubmittedBackupEvent;

  const factory BackupEvent.registerSubmitted(String email, String password) =
      RegisterSubmittedBackupEvent;

  const factory BackupEvent.signOutPressed() = SignOutPressedBackupEvent;

  const factory BackupEvent.uploadPressed() = UploadPressedBackupEvent;

  const factory BackupEvent.restorePressed() = RestorePressedBackupEvent;
}
