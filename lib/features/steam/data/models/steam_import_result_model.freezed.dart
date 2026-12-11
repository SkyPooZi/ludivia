// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'steam_import_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SteamImportResultModel {

 int get added; int get updated; int get linked;@JsonKey(name: 'imported_at') DateTime get importedAt;
/// Create a copy of SteamImportResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SteamImportResultModelCopyWith<SteamImportResultModel> get copyWith => _$SteamImportResultModelCopyWithImpl<SteamImportResultModel>(this as SteamImportResultModel, _$identity);

  /// Serializes this SteamImportResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SteamImportResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamImportResultModel&&(identical(other.added, _this.added) || other.added == _this.added)&&(identical(other.updated, _this.updated) || other.updated == _this.updated)&&(identical(other.linked, _this.linked) || other.linked == _this.linked)&&(identical(other.importedAt, _this.importedAt) || other.importedAt == _this.importedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SteamImportResultModel;
  return Object.hash(runtimeType,_this.added,_this.updated,_this.linked,_this.importedAt);
}

@override
String toString() {
  final _this = this as SteamImportResultModel;
  return 'SteamImportResultModel(added: ${_this.added}, updated: ${_this.updated}, linked: ${_this.linked}, importedAt: ${_this.importedAt})';
}


}

/// @nodoc
abstract mixin class $SteamImportResultModelCopyWith<$Res>  {
  factory $SteamImportResultModelCopyWith(SteamImportResultModel value, $Res Function(SteamImportResultModel) _then) = _$SteamImportResultModelCopyWithImpl;
@useResult
$Res call({
 int added, int updated, int linked,@JsonKey(name: 'imported_at') DateTime importedAt
});




}
/// @nodoc
class _$SteamImportResultModelCopyWithImpl<$Res>
    implements $SteamImportResultModelCopyWith<$Res> {
  _$SteamImportResultModelCopyWithImpl(this._self, this._then);

  final SteamImportResultModel _self;
  final $Res Function(SteamImportResultModel) _then;

/// Create a copy of SteamImportResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? added = null,Object? updated = null,Object? linked = null,Object? importedAt = null,}) {
  return _then(SteamImportResultModel(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as int,importedAt: null == importedAt ? _self.importedAt : importedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SteamImportResultModel].
extension SteamImportResultModelPatterns on SteamImportResultModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SteamImportResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SteamImportResultModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SteamImportResultModel value)  $default,){
final _that = this;
switch (_that) {
case _SteamImportResultModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SteamImportResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _SteamImportResultModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int added,  int updated,  int linked, @JsonKey(name: 'imported_at')  DateTime importedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SteamImportResultModel() when $default != null:
return $default(_that.added,_that.updated,_that.linked,_that.importedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int added,  int updated,  int linked, @JsonKey(name: 'imported_at')  DateTime importedAt)  $default,) {final _that = this;
switch (_that) {
case _SteamImportResultModel():
return $default(_that.added,_that.updated,_that.linked,_that.importedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int added,  int updated,  int linked, @JsonKey(name: 'imported_at')  DateTime importedAt)?  $default,) {final _that = this;
switch (_that) {
case _SteamImportResultModel() when $default != null:
return $default(_that.added,_that.updated,_that.linked,_that.importedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SteamImportResultModel extends SteamImportResultModel {
  const _SteamImportResultModel({this.added = 0, this.updated = 0, this.linked = 0, @JsonKey(name: 'imported_at') required this.importedAt}): super._();
  factory _SteamImportResultModel.fromJson(Map<String, dynamic> json) => _$SteamImportResultModelFromJson(json);

@override@JsonKey() final  int added;
@override@JsonKey() final  int updated;
@override@JsonKey() final  int linked;
@override@JsonKey(name: 'imported_at') final  DateTime importedAt;

/// Create a copy of SteamImportResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SteamImportResultModelCopyWith<_SteamImportResultModel> get copyWith => __$SteamImportResultModelCopyWithImpl<_SteamImportResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SteamImportResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SteamImportResultModel&&(identical(other.added, added) || other.added == added)&&(identical(other.updated, updated) || other.updated == updated)&&(identical(other.linked, linked) || other.linked == linked)&&(identical(other.importedAt, importedAt) || other.importedAt == importedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,added,updated,linked,importedAt);
}

@override
String toString() {
    return 'SteamImportResultModel(added: $added, updated: $updated, linked: $linked, importedAt: $importedAt)';
}


}

/// @nodoc
abstract mixin class _$SteamImportResultModelCopyWith<$Res> implements $SteamImportResultModelCopyWith<$Res> {
  factory _$SteamImportResultModelCopyWith(_SteamImportResultModel value, $Res Function(_SteamImportResultModel) _then) = __$SteamImportResultModelCopyWithImpl;
@override @useResult
$Res call({
 int added, int updated, int linked,@JsonKey(name: 'imported_at') DateTime importedAt
});




}
/// @nodoc
class __$SteamImportResultModelCopyWithImpl<$Res>
    implements _$SteamImportResultModelCopyWith<$Res> {
  __$SteamImportResultModelCopyWithImpl(this._self, this._then);

  final _SteamImportResultModel _self;
  final $Res Function(_SteamImportResultModel) _then;

/// Create a copy of SteamImportResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? added = null,Object? updated = null,Object? linked = null,Object? importedAt = null,}) {
  return _then(_SteamImportResultModel(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,linked: null == linked ? _self.linked : linked // ignore: cast_nullable_to_non_nullable
as int,importedAt: null == importedAt ? _self.importedAt : importedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
