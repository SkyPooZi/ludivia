// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlaySessionModel {

 int? get id;@JsonKey(name: 'game_id') int get gameId;@DateOnlyConverter() DateTime get date;@JsonKey(name: 'duration_minutes') int get durationMinutes; String? get note; String get source;
/// Create a copy of PlaySessionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaySessionModelCopyWith<PlaySessionModel> get copyWith => _$PlaySessionModelCopyWithImpl<PlaySessionModel>(this as PlaySessionModel, _$identity);

  /// Serializes this PlaySessionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaySessionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaySessionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.gameId, _this.gameId) || other.gameId == _this.gameId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaySessionModel;
  return Object.hash(runtimeType,_this.id,_this.gameId,_this.date,_this.durationMinutes,_this.note,_this.source);
}

@override
String toString() {
  final _this = this as PlaySessionModel;
  return 'PlaySessionModel(id: ${_this.id}, gameId: ${_this.gameId}, date: ${_this.date}, durationMinutes: ${_this.durationMinutes}, note: ${_this.note}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $PlaySessionModelCopyWith<$Res>  {
  factory $PlaySessionModelCopyWith(PlaySessionModel value, $Res Function(PlaySessionModel) _then) = _$PlaySessionModelCopyWithImpl;
@useResult
$Res call({
 int? id,@JsonKey(name: 'game_id') int gameId,@DateOnlyConverter() DateTime date,@JsonKey(name: 'duration_minutes') int durationMinutes, String? note, String source
});




}
/// @nodoc
class _$PlaySessionModelCopyWithImpl<$Res>
    implements $PlaySessionModelCopyWith<$Res> {
  _$PlaySessionModelCopyWithImpl(this._self, this._then);

  final PlaySessionModel _self;
  final $Res Function(PlaySessionModel) _then;

/// Create a copy of PlaySessionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? gameId = null,Object? date = null,Object? durationMinutes = null,Object? note = freezed,Object? source = null,}) {
  return _then(PlaySessionModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaySessionModel].
extension PlaySessionModelPatterns on PlaySessionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaySessionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaySessionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaySessionModel value)  $default,){
final _that = this;
switch (_that) {
case _PlaySessionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaySessionModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlaySessionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'game_id')  int gameId, @DateOnlyConverter()  DateTime date, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String? note,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaySessionModel() when $default != null:
return $default(_that.id,_that.gameId,_that.date,_that.durationMinutes,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'game_id')  int gameId, @DateOnlyConverter()  DateTime date, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String? note,  String source)  $default,) {final _that = this;
switch (_that) {
case _PlaySessionModel():
return $default(_that.id,_that.gameId,_that.date,_that.durationMinutes,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id, @JsonKey(name: 'game_id')  int gameId, @DateOnlyConverter()  DateTime date, @JsonKey(name: 'duration_minutes')  int durationMinutes,  String? note,  String source)?  $default,) {final _that = this;
switch (_that) {
case _PlaySessionModel() when $default != null:
return $default(_that.id,_that.gameId,_that.date,_that.durationMinutes,_that.note,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaySessionModel extends PlaySessionModel {
  const _PlaySessionModel({this.id, @JsonKey(name: 'game_id') required this.gameId, @DateOnlyConverter() required this.date, @JsonKey(name: 'duration_minutes') required this.durationMinutes, this.note, this.source = PlaySessionEntity.sourceManual}): super._();
  factory _PlaySessionModel.fromJson(Map<String, dynamic> json) => _$PlaySessionModelFromJson(json);

@override final  int? id;
@override@JsonKey(name: 'game_id') final  int gameId;
@override@DateOnlyConverter() final  DateTime date;
@override@JsonKey(name: 'duration_minutes') final  int durationMinutes;
@override final  String? note;
@override@JsonKey() final  String source;

/// Create a copy of PlaySessionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaySessionModelCopyWith<_PlaySessionModel> get copyWith => __$PlaySessionModelCopyWithImpl<_PlaySessionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaySessionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaySessionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.gameId, gameId) || other.gameId == gameId)&&(identical(other.date, date) || other.date == date)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.note, note) || other.note == note)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,gameId,date,durationMinutes,note,source);
}

@override
String toString() {
    return 'PlaySessionModel(id: $id, gameId: $gameId, date: $date, durationMinutes: $durationMinutes, note: $note, source: $source)';
}


}

/// @nodoc
abstract mixin class _$PlaySessionModelCopyWith<$Res> implements $PlaySessionModelCopyWith<$Res> {
  factory _$PlaySessionModelCopyWith(_PlaySessionModel value, $Res Function(_PlaySessionModel) _then) = __$PlaySessionModelCopyWithImpl;
@override @useResult
$Res call({
 int? id,@JsonKey(name: 'game_id') int gameId,@DateOnlyConverter() DateTime date,@JsonKey(name: 'duration_minutes') int durationMinutes, String? note, String source
});




}
/// @nodoc
class __$PlaySessionModelCopyWithImpl<$Res>
    implements _$PlaySessionModelCopyWith<$Res> {
  __$PlaySessionModelCopyWithImpl(this._self, this._then);

  final _PlaySessionModel _self;
  final $Res Function(_PlaySessionModel) _then;

/// Create a copy of PlaySessionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? gameId = null,Object? date = null,Object? durationMinutes = null,Object? note = freezed,Object? source = null,}) {
  return _then(_PlaySessionModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,gameId: null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
