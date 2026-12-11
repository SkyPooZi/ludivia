import 'package:equatable/equatable.dart';

class BackupUserEntity extends Equatable {
  const BackupUserEntity({required this.uid, required this.email});

  static const BackupUserEntity empty = BackupUserEntity(uid: '', email: '');

  final String uid;
  final String email;

  BackupUserEntity copyWith({String? uid, String? email}) {
    return BackupUserEntity(uid: uid ?? this.uid, email: email ?? this.email);
  }

  @override
  List<Object?> get props => [uid, email];
}
