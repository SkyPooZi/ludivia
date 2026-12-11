import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/steam_import_result_entity.dart';

part 'steam_import_result_model.freezed.dart';

part 'steam_import_result_model.g.dart';

@freezed
abstract class SteamImportResultModel with _$SteamImportResultModel {
  const SteamImportResultModel._();

  const factory SteamImportResultModel({
    @Default(0) int added,
    @Default(0) int updated,
    @Default(0) int linked,
    @JsonKey(name: 'imported_at') required DateTime importedAt,
  }) = _SteamImportResultModel;

  factory SteamImportResultModel.fromJson(Map<String, dynamic> json) =>
      _$SteamImportResultModelFromJson(json);

  SteamImportResultEntity toEntity() => SteamImportResultEntity(
    added: added,
    updated: updated,
    linked: linked,
    importedAt: importedAt,
  );

  factory SteamImportResultModel.fromEntity(SteamImportResultEntity e) =>
      SteamImportResultModel(
        added: e.added,
        updated: e.updated,
        linked: e.linked,
        importedAt: e.importedAt,
      );
}
