import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/backup_user_entity.dart';

part 'backup_user_model.freezed.dart';

part 'backup_user_model.g.dart';

@freezed
abstract class BackupUserModel with _$BackupUserModel {
  const BackupUserModel._();

  const factory BackupUserModel({
    required String uid,
    @Default('') String email,
  }) = _BackupUserModel;

  factory BackupUserModel.fromJson(Map<String, dynamic> json) =>
      _$BackupUserModelFromJson(json);

  BackupUserEntity toEntity() => BackupUserEntity(uid: uid, email: email);

  factory BackupUserModel.fromEntity(BackupUserEntity e) =>
      BackupUserModel(uid: e.uid, email: e.email);
}
