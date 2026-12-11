// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_snapshot_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupSnapshotModel {

 List<GameModel> get games; List<PlaySessionModel> get sessions;
/// Create a copy of BackupSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSnapshotModelCopyWith<BackupSnapshotModel> get copyWith => _$BackupSnapshotModelCopyWithImpl<BackupSnapshotModel>(this as BackupSnapshotModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupSnapshotModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSnapshotModel&&const DeepCollectionEquality().equals(other.games, _this.games)&&const DeepCollectionEquality().equals(other.sessions, _this.sessions));
}


@override
int get hashCode {
  final _this = this as BackupSnapshotModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.games),const DeepCollectionEquality().hash(_this.sessions));
}

@override
String toString() {
  final _this = this as BackupSnapshotModel;
  return 'BackupSnapshotModel(games: ${_this.games}, sessions: ${_this.sessions})';
}


}

/// @nodoc
abstract mixin class $BackupSnapshotModelCopyWith<$Res>  {
  factory $BackupSnapshotModelCopyWith(BackupSnapshotModel value, $Res Function(BackupSnapshotModel) _then) = _$BackupSnapshotModelCopyWithImpl;
@useResult
$Res call({
 List<GameModel> games, List<PlaySessionModel> sessions
});




}
/// @nodoc
class _$BackupSnapshotModelCopyWithImpl<$Res>
    implements $BackupSnapshotModelCopyWith<$Res> {
  _$BackupSnapshotModelCopyWithImpl(this._self, this._then);

  final BackupSnapshotModel _self;
  final $Res Function(BackupSnapshotModel) _then;

/// Create a copy of BackupSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? games = null,Object? sessions = null,}) {
  return _then(BackupSnapshotModel(
games: null == games ? _self.games : games // ignore: cast_nullable_to_non_nullable
as List<GameModel>,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<PlaySessionModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupSnapshotModel].
extension BackupSnapshotModelPatterns on BackupSnapshotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSnapshotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSnapshotModel value)  $default,){
final _that = this;
switch (_that) {
case _BackupSnapshotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSnapshotModel value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSnapshotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GameModel> games,  List<PlaySessionModel> sessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSnapshotModel() when $default != null:
return $default(_that.games,_that.sessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GameModel> games,  List<PlaySessionModel> sessions)  $default,) {final _that = this;
switch (_that) {
case _BackupSnapshotModel():
return $default(_that.games,_that.sessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GameModel> games,  List<PlaySessionModel> sessions)?  $default,) {final _that = this;
switch (_that) {
case _BackupSnapshotModel() when $default != null:
return $default(_that.games,_that.sessions);case _:
  return null;

}
}

}

/// @nodoc


class _BackupSnapshotModel extends BackupSnapshotModel {
  const _BackupSnapshotModel({ List<GameModel> games = const <GameModel>[],  List<PlaySessionModel> sessions = const <PlaySessionModel>[]}): _games = games,_sessions = sessions,super._();
  

 final  List<GameModel> _games;
@override@JsonKey() List<GameModel> get games {
  if (_games is EqualUnmodifiableListView) return _games;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_games);
}

 final  List<PlaySessionModel> _sessions;
@override@JsonKey() List<PlaySessionModel> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}


/// Create a copy of BackupSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSnapshotModelCopyWith<_BackupSnapshotModel> get copyWith => __$BackupSnapshotModelCopyWithImpl<_BackupSnapshotModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSnapshotModel&&const DeepCollectionEquality().equals(other.games, _games)&&const DeepCollectionEquality().equals(other.sessions, _sessions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_games),const DeepCollectionEquality().hash(_sessions));
}

@override
String toString() {
    return 'BackupSnapshotModel(games: $games, sessions: $sessions)';
}


}

/// @nodoc
abstract mixin class _$BackupSnapshotModelCopyWith<$Res> implements $BackupSnapshotModelCopyWith<$Res> {
  factory _$BackupSnapshotModelCopyWith(_BackupSnapshotModel value, $Res Function(_BackupSnapshotModel) _then) = __$BackupSnapshotModelCopyWithImpl;
@override @useResult
$Res call({
 List<GameModel> games, List<PlaySessionModel> sessions
});




}
/// @nodoc
class __$BackupSnapshotModelCopyWithImpl<$Res>
    implements _$BackupSnapshotModelCopyWith<$Res> {
  __$BackupSnapshotModelCopyWithImpl(this._self, this._then);

  final _BackupSnapshotModel _self;
  final $Res Function(_BackupSnapshotModel) _then;

/// Create a copy of BackupSnapshotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? games = null,Object? sessions = null,}) {
  return _then(_BackupSnapshotModel(
games: null == games ? _self._games : games // ignore: cast_nullable_to_non_nullable
as List<GameModel>,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<PlaySessionModel>,
  ));
}


}

// dart format on
