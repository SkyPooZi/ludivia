// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'steam_import_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SteamImportResultModel _$SteamImportResultModelFromJson(
  Map<String, dynamic> json,
) => _SteamImportResultModel(
  added: (json['added'] as num?)?.toInt() ?? 0,
  updated: (json['updated'] as num?)?.toInt() ?? 0,
  linked: (json['linked'] as num?)?.toInt() ?? 0,
  importedAt: DateTime.parse(json['imported_at'] as String),
);

Map<String, dynamic> _$SteamImportResultModelToJson(
  _SteamImportResultModel instance,
) => <String, dynamic>{
  'added': instance.added,
  'updated': instance.updated,
  'linked': instance.linked,
  'imported_at': instance.importedAt.toIso8601String(),
};
