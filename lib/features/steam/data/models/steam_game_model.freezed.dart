// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'steam_game_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SteamGameModel {

@JsonKey(name: 'appid') int get appId; String get name;@JsonKey(name: 'playtime_forever') int get playtimeForever;@JsonKey(name: 'rtime_last_played')@SteamEpochConverter() DateTime? get lastPlayedAt;
/// Create a copy of SteamGameModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SteamGameModelCopyWith<SteamGameModel> get copyWith => _$SteamGameModelCopyWithImpl<SteamGameModel>(this as SteamGameModel, _$identity);

  /// Serializes this SteamGameModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SteamGameModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamGameModel&&(identical(other.appId, _this.appId) || other.appId == _this.appId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.playtimeForever, _this.playtimeForever) || other.playtimeForever == _this.playtimeForever)&&(identical(other.lastPlayedAt, _this.lastPlayedAt) || other.lastPlayedAt == _this.lastPlayedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SteamGameModel;
  return Object.hash(runtimeType,_this.appId,_this.name,_this.playtimeForever,_this.lastPlayedAt);
}

@override
String toString() {
  final _this = this as SteamGameModel;
  return 'SteamGameModel(appId: ${_this.appId}, name: ${_this.name}, playtimeForever: ${_this.playtimeForever}, lastPlayedAt: ${_this.lastPlayedAt})';
}


}

/// @nodoc
abstract mixin class $SteamGameModelCopyWith<$Res>  {
  factory $SteamGameModelCopyWith(SteamGameModel value, $Res Function(SteamGameModel) _then) = _$SteamGameModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'appid') int appId, String name,@JsonKey(name: 'playtime_forever') int playtimeForever,@JsonKey(name: 'rtime_last_played')@SteamEpochConverter() DateTime? lastPlayedAt
});




}
/// @nodoc
class _$SteamGameModelCopyWithImpl<$Res>
    implements $SteamGameModelCopyWith<$Res> {
  _$SteamGameModelCopyWithImpl(this._self, this._then);

  final SteamGameModel _self;
  final $Res Function(SteamGameModel) _then;

/// Create a copy of SteamGameModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appId = null,Object? name = null,Object? playtimeForever = null,Object? lastPlayedAt = freezed,}) {
  return _then(SteamGameModel(
appId: null == appId ? _self.appId : appId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,playtimeForever: null == playtimeForever ? _self.playtimeForever : playtimeForever // ignore: cast_nullable_to_non_nullable
as int,lastPlayedAt: freezed == lastPlayedAt ? _self.lastPlayedAt : lastPlayedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SteamGameModel].
extension SteamGameModelPatterns on SteamGameModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SteamGameModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SteamGameModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SteamGameModel value)  $default,){
final _that = this;
switch (_that) {
case _SteamGameModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SteamGameModel value)?  $default,){
final _that = this;
switch (_that) {
case _SteamGameModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'appid')  int appId,  String name, @JsonKey(name: 'playtime_forever')  int playtimeForever, @JsonKey(name: 'rtime_last_played')@SteamEpochConverter()  DateTime? lastPlayedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SteamGameModel() when $default != null:
return $default(_that.appId,_that.name,_that.playtimeForever,_that.lastPlayedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'appid')  int appId,  String name, @JsonKey(name: 'playtime_forever')  int playtimeForever, @JsonKey(name: 'rtime_last_played')@SteamEpochConverter()  DateTime? lastPlayedAt)  $default,) {final _that = this;
switch (_that) {
case _SteamGameModel():
return $default(_that.appId,_that.name,_that.playtimeForever,_that.lastPlayedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'appid')  int appId,  String name, @JsonKey(name: 'playtime_forever')  int playtimeForever, @JsonKey(name: 'rtime_last_played')@SteamEpochConverter()  DateTime? lastPlayedAt)?  $default,) {final _that = this;
switch (_that) {
case _SteamGameModel() when $default != null:
return $default(_that.appId,_that.name,_that.playtimeForever,_that.lastPlayedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SteamGameModel extends SteamGameModel {
  const _SteamGameModel({@JsonKey(name: 'appid') required this.appId, required this.name, @JsonKey(name: 'playtime_forever') this.playtimeForever = 0, @JsonKey(name: 'rtime_last_played')@SteamEpochConverter() this.lastPlayedAt}): super._();
  factory _SteamGameModel.fromJson(Map<String, dynamic> json) => _$SteamGameModelFromJson(json);

@override@JsonKey(name: 'appid') final  int appId;
@override final  String name;
@override@JsonKey(name: 'playtime_forever') final  int playtimeForever;
@override@JsonKey(name: 'rtime_last_played')@SteamEpochConverter() final  DateTime? lastPlayedAt;

/// Create a copy of SteamGameModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SteamGameModelCopyWith<_SteamGameModel> get copyWith => __$SteamGameModelCopyWithImpl<_SteamGameModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SteamGameModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SteamGameModel&&(identical(other.appId, appId) || other.appId == appId)&&(identical(other.name, name) || other.name == name)&&(identical(other.playtimeForever, playtimeForever) || other.playtimeForever == playtimeForever)&&(identical(other.lastPlayedAt, lastPlayedAt) || other.lastPlayedAt == lastPlayedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,appId,name,playtimeForever,lastPlayedAt);
}

@override
String toString() {
    return 'SteamGameModel(appId: $appId, name: $name, playtimeForever: $playtimeForever, lastPlayedAt: $lastPlayedAt)';
}


}

/// @nodoc
abstract mixin class _$SteamGameModelCopyWith<$Res> implements $SteamGameModelCopyWith<$Res> {
  factory _$SteamGameModelCopyWith(_SteamGameModel value, $Res Function(_SteamGameModel) _then) = __$SteamGameModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'appid') int appId, String name,@JsonKey(name: 'playtime_forever') int playtimeForever,@JsonKey(name: 'rtime_last_played')@SteamEpochConverter() DateTime? lastPlayedAt
});




}
/// @nodoc
class __$SteamGameModelCopyWithImpl<$Res>
    implements _$SteamGameModelCopyWith<$Res> {
  __$SteamGameModelCopyWithImpl(this._self, this._then);

  final _SteamGameModel _self;
  final $Res Function(_SteamGameModel) _then;

/// Create a copy of SteamGameModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appId = null,Object? name = null,Object? playtimeForever = null,Object? lastPlayedAt = freezed,}) {
  return _then(_SteamGameModel(
appId: null == appId ? _self.appId : appId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,playtimeForever: null == playtimeForever ? _self.playtimeForever : playtimeForever // ignore: cast_nullable_to_non_nullable
as int,lastPlayedAt: freezed == lastPlayedAt ? _self.lastPlayedAt : lastPlayedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
