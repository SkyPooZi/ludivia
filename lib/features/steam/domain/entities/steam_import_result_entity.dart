import 'package:equatable/equatable.dart';

class SteamImportResultEntity extends Equatable {
  const SteamImportResultEntity({
    required this.added,
    required this.updated,
    required this.linked,
    required this.importedAt,
  });

  static final SteamImportResultEntity empty = SteamImportResultEntity(
    added: 0,
    updated: 0,
    linked: 0,
    importedAt: DateTime.fromMillisecondsSinceEpoch(0),
  );

  final int added;

  final int updated;

  final int linked;
  final DateTime importedAt;

  int get total => added + updated + linked;

  SteamImportResultEntity copyWith({
    int? added,
    int? updated,
    int? linked,
    DateTime? importedAt,
  }) {
    return SteamImportResultEntity(
      added: added ?? this.added,
      updated: updated ?? this.updated,
      linked: linked ?? this.linked,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  List<Object?> get props => [added, updated, linked, importedAt];
}
