// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupResultModel {

@JsonKey(name: 'game_count') int get gameCount;@JsonKey(name: 'session_count') int get sessionCount; DateTime get at;
/// Create a copy of BackupResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupResultModelCopyWith<BackupResultModel> get copyWith => _$BackupResultModelCopyWithImpl<BackupResultModel>(this as BackupResultModel, _$identity);

  /// Serializes this BackupResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupResultModel&&(identical(other.gameCount, _this.gameCount) || other.gameCount == _this.gameCount)&&(identical(other.sessionCount, _this.sessionCount) || other.sessionCount == _this.sessionCount)&&(identical(other.at, _this.at) || other.at == _this.at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupResultModel;
  return Object.hash(runtimeType,_this.gameCount,_this.sessionCount,_this.at);
}

@override
String toString() {
  final _this = this as BackupResultModel;
  return 'BackupResultModel(gameCount: ${_this.gameCount}, sessionCount: ${_this.sessionCount}, at: ${_this.at})';
}


}

/// @nodoc
abstract mixin class $BackupResultModelCopyWith<$Res>  {
  factory $BackupResultModelCopyWith(BackupResultModel value, $Res Function(BackupResultModel) _then) = _$BackupResultModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'game_count') int gameCount,@JsonKey(name: 'session_count') int sessionCount, DateTime at
});




}
/// @nodoc
class _$BackupResultModelCopyWithImpl<$Res>
    implements $BackupResultModelCopyWith<$Res> {
  _$BackupResultModelCopyWithImpl(this._self, this._then);

  final BackupResultModel _self;
  final $Res Function(BackupResultModel) _then;

/// Create a copy of BackupResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameCount = null,Object? sessionCount = null,Object? at = null,}) {
  return _then(BackupResultModel(
gameCount: null == gameCount ? _self.gameCount : gameCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupResultModel].
extension BackupResultModelPatterns on BackupResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupResultModel value)  $default,){
final _that = this;
switch (_that) {
case _BackupResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _BackupResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'game_count')  int gameCount, @JsonKey(name: 'session_count')  int sessionCount,  DateTime at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupResultModel() when $default != null:
return $default(_that.gameCount,_that.sessionCount,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'game_count')  int gameCount, @JsonKey(name: 'session_count')  int sessionCount,  DateTime at)  $default,) {final _that = this;
switch (_that) {
case _BackupResultModel():
return $default(_that.gameCount,_that.sessionCount,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'game_count')  int gameCount, @JsonKey(name: 'session_count')  int sessionCount,  DateTime at)?  $default,) {final _that = this;
switch (_that) {
case _BackupResultModel() when $default != null:
return $default(_that.gameCount,_that.sessionCount,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupResultModel extends BackupResultModel {
  const _BackupResultModel({@JsonKey(name: 'game_count') this.gameCount = 0, @JsonKey(name: 'session_count') this.sessionCount = 0, required this.at}): super._();
  factory _BackupResultModel.fromJson(Map<String, dynamic> json) => _$BackupResultModelFromJson(json);

@override@JsonKey(name: 'game_count') final  int gameCount;
@override@JsonKey(name: 'session_count') final  int sessionCount;
@override final  DateTime at;

/// Create a copy of BackupResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupResultModelCopyWith<_BackupResultModel> get copyWith => __$BackupResultModelCopyWithImpl<_BackupResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupResultModel&&(identical(other.gameCount, gameCount) || other.gameCount == gameCount)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameCount,sessionCount,at);
}

@override
String toString() {
    return 'BackupResultModel(gameCount: $gameCount, sessionCount: $sessionCount, at: $at)';
}


}

/// @nodoc
abstract mixin class _$BackupResultModelCopyWith<$Res> implements $BackupResultModelCopyWith<$Res> {
  factory _$BackupResultModelCopyWith(_BackupResultModel value, $Res Function(_BackupResultModel) _then) = __$BackupResultModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'game_count') int gameCount,@JsonKey(name: 'session_count') int sessionCount, DateTime at
});




}
/// @nodoc
class __$BackupResultModelCopyWithImpl<$Res>
    implements _$BackupResultModelCopyWith<$Res> {
  __$BackupResultModelCopyWithImpl(this._self, this._then);

  final _BackupResultModel _self;
  final $Res Function(_BackupResultModel) _then;

/// Create a copy of BackupResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameCount = null,Object? sessionCount = null,Object? at = null,}) {
  return _then(_BackupResultModel(
gameCount: null == gameCount ? _self.gameCount : gameCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
