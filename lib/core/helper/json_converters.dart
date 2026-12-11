import 'package:freezed_annotation/freezed_annotation.dart';

import '../service/formatted_service.dart';

class BoolIntConverter implements JsonConverter<bool, Object?> {
  const BoolIntConverter();

  @override
  bool fromJson(Object? json) => json == true || json == 1;

  @override
  Object toJson(bool object) => object ? 1 : 0;
}

class DateOnlyConverter implements JsonConverter<DateTime, String> {
  const DateOnlyConverter();

  @override
  DateTime fromJson(String json) => DateTime.tryParse(json) ?? DateTime.now();

  @override
  String toJson(DateTime object) => FormattedService.isoDate(object);
}
