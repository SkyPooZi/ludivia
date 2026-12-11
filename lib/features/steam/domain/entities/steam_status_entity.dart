import 'package:equatable/equatable.dart';

import 'steam_credentials_entity.dart';

class SteamStatusEntity extends Equatable {
  const SteamStatusEntity({this.credentials, this.lastImportAt});

  static const SteamStatusEntity empty = SteamStatusEntity();

  final SteamCredentialsEntity? credentials;
  final DateTime? lastImportAt;

  bool get linked => credentials != null;

  @override
  List<Object?> get props => [credentials, lastImportAt];
}
