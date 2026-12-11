// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_game_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopGameModel {

@JsonKey(name: 'game_id') int get gameId; String get title; int get minutes;
/// Create a copy of TopGameModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopGameModelCopyWith<TopGameModel> get copyWith => _$TopGameModelCopyWithImpl<TopGameModel>(this as TopGameModel, _$identity);

  /// Serializes this TopGameModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TopGameModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopGameModel&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TopGameModel;
  return Object.hash(runtimeType,_this.gameId,_this.title,_this.minutes);
}

@override
String toString() {
  final _this = this as TopGameModel;
  return 'TopGameModel(gameId: ${_this.gameId}, title: ${_this.title}, minutes: ${_this.minutes})';
}


}

/// @nodoc
abstract mixin class $TopGameModelCopyWith<$Res>  {
  factory $TopGameModelCopyWith(TopGameModel value, $Res Function(TopGameModel) _then) = _$TopGameModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'game_id') int gameId, String title, int minutes
});




}
/// @nodoc
class _$TopGameModelCopyWithImpl<$Res>
    implements $TopGameModelCopyWith<$Res> {
  _$TopGameModelCopyWithImpl(this._self, this._then);

  final TopGameModel _self;
  final $Res Function(TopGameModel) _then;

/// Create a copy of TopGameModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? gameId = null,Object? title = null,Object? minutes = null,}) {
  return _then(TopGameModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TopGameModel].
extension TopGameModelPatterns on TopGameModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopGameModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopGameModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopGameModel value)  $default,){
final _that = this;
switch (_that) {
case _TopGameModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopGameModel value)?  $default,){
final _that = this;
switch (_that) {
case _TopGameModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'game_id')  int gameId,  String title,  int minutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopGameModel() when $default != null:
return $default(_that.gameId,_that.title,_that.minutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'game_id')  int gameId,  String title,  int minutes)  $default,) {final _that = this;
switch (_that) {
case _TopGameModel():
return $default(_that.gameId,_that.title,_that.minutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'game_id')  int gameId,  String title,  int minutes)?  $default,) {final _that = this;
switch (_that) {
case _TopGameModel() when $default != null:
return $default(_that.gameId,_that.title,_that.minutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopGameModel extends TopGameModel {
  const _TopGameModel({@JsonKey(name: 'game_id') required this.gameId, required this.title, this.minutes = 0}): super._();
  factory _TopGameModel.fromJson(Map<String, dynamic> json) => _$TopGameModelFromJson(json);

@override@JsonKey(name: 'game_id') final  int gameId;
@override final  String title;
@override@JsonKey() final  int minutes;

/// Create a copy of TopGameModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopGameModelCopyWith<_TopGameModel> get copyWith => __$TopGameModelCopyWithImpl<_TopGameModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopGameModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopGameModel&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.title, title) || other.title == title)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,gameId,title,minutes);
}

@override
String toString() {
    return 'TopGameModel(gameId: $gameId, title: $title, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class _$TopGameModelCopyWith<$Res> implements $TopGameModelCopyWith<$Res> {
  factory _$TopGameModelCopyWith(_TopGameModel value, $Res Function(_TopGameModel) _then) = __$TopGameModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'game_id') int gameId, String title, int minutes
});




}
/// @nodoc
class __$TopGameModelCopyWithImpl<$Res>
    implements _$TopGameModelCopyWith<$Res> {
  __$TopGameModelCopyWithImpl(this._self, this._then);

  final _TopGameModel _self;
  final $Res Function(_TopGameModel) _then;

/// Create a copy of TopGameModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? gameId = null,Object? title = null,Object? minutes = null,}) {
  return _then(_TopGameModel(
gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
