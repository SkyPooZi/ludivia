// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'steam_credentials_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SteamCredentialsModel {

@JsonKey(name: 'steam_id') String get steamId;@JsonKey(name: 'api_key') String get apiKey;
/// Create a copy of SteamCredentialsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SteamCredentialsModelCopyWith<SteamCredentialsModel> get copyWith => _$SteamCredentialsModelCopyWithImpl<SteamCredentialsModel>(this as SteamCredentialsModel, _$identity);

  /// Serializes this SteamCredentialsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SteamCredentialsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamCredentialsModel&&(identical(other.steamId, _this.steamId) || other.steamId == _this.steamId)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SteamCredentialsModel;
  return Object.hash(runtimeType,_this.steamId,_this.apiKey);
}

@override
String toString() {
  final _this = this as SteamCredentialsModel;
  return 'SteamCredentialsModel(steamId: ${_this.steamId}, apiKey: ${_this.apiKey})';
}


}

/// @nodoc
abstract mixin class $SteamCredentialsModelCopyWith<$Res>  {
  factory $SteamCredentialsModelCopyWith(SteamCredentialsModel value, $Res Function(SteamCredentialsModel) _then) = _$SteamCredentialsModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'steam_id') String steamId,@JsonKey(name: 'api_key') String apiKey
});




}
/// @nodoc
class _$SteamCredentialsModelCopyWithImpl<$Res>
    implements $SteamCredentialsModelCopyWith<$Res> {
  _$SteamCredentialsModelCopyWithImpl(this._self, this._then);

  final SteamCredentialsModel _self;
  final $Res Function(SteamCredentialsModel) _then;

/// Create a copy of SteamCredentialsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? steamId = null,Object? apiKey = null,}) {
  return _then(SteamCredentialsModel(
steamId: null == steamId ? _self.steamId : steamId // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SteamCredentialsModel].
extension SteamCredentialsModelPatterns on SteamCredentialsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SteamCredentialsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SteamCredentialsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SteamCredentialsModel value)  $default,){
final _that = this;
switch (_that) {
case _SteamCredentialsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SteamCredentialsModel value)?  $default,){
final _that = this;
switch (_that) {
case _SteamCredentialsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'steam_id')  String steamId, @JsonKey(name: 'api_key')  String apiKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SteamCredentialsModel() when $default != null:
return $default(_that.steamId,_that.apiKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'steam_id')  String steamId, @JsonKey(name: 'api_key')  String apiKey)  $default,) {final _that = this;
switch (_that) {
case _SteamCredentialsModel():
return $default(_that.steamId,_that.apiKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'steam_id')  String steamId, @JsonKey(name: 'api_key')  String apiKey)?  $default,) {final _that = this;
switch (_that) {
case _SteamCredentialsModel() when $default != null:
return $default(_that.steamId,_that.apiKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SteamCredentialsModel extends SteamCredentialsModel {
  const _SteamCredentialsModel({@JsonKey(name: 'steam_id') required this.steamId, @JsonKey(name: 'api_key') required this.apiKey}): super._();
  factory _SteamCredentialsModel.fromJson(Map<String, dynamic> json) => _$SteamCredentialsModelFromJson(json);

@override@JsonKey(name: 'steam_id') final  String steamId;
@override@JsonKey(name: 'api_key') final  String apiKey;

/// Create a copy of SteamCredentialsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SteamCredentialsModelCopyWith<_SteamCredentialsModel> get copyWith => __$SteamCredentialsModelCopyWithImpl<_SteamCredentialsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SteamCredentialsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SteamCredentialsModel&&(identical(other.steamId, steamId) || other.steamId == steamId)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,steamId,apiKey);
}

@override
String toString() {
    return 'SteamCredentialsModel(steamId: $steamId, apiKey: $apiKey)';
}


}

/// @nodoc
abstract mixin class _$SteamCredentialsModelCopyWith<$Res> implements $SteamCredentialsModelCopyWith<$Res> {
  factory _$SteamCredentialsModelCopyWith(_SteamCredentialsModel value, $Res Function(_SteamCredentialsModel) _then) = __$SteamCredentialsModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'steam_id') String steamId,@JsonKey(name: 'api_key') String apiKey
});




}
/// @nodoc
class __$SteamCredentialsModelCopyWithImpl<$Res>
    implements _$SteamCredentialsModelCopyWith<$Res> {
  __$SteamCredentialsModelCopyWithImpl(this._self, this._then);

  final _SteamCredentialsModel _self;
  final $Res Function(_SteamCredentialsModel) _then;

/// Create a copy of SteamCredentialsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? steamId = null,Object? apiKey = null,}) {
  return _then(_SteamCredentialsModel(
steamId: null == steamId ? _self.steamId : steamId // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
