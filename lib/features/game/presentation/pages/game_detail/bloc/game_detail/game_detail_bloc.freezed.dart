// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameDetailEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailEvent()';
}


}

/// @nodoc
class $GameDetailEventCopyWith<$Res>  {
$GameDetailEventCopyWith(GameDetailEvent _, $Res Function(GameDetailEvent) __);
}


/// Adds pattern-matching-related methods to [GameDetailEvent].
extension GameDetailEventPatterns on GameDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedGameDetailEvent value)?  started,TResult Function( RefreshedGameDetailEvent value)?  refreshed,TResult Function( StatusChangedGameDetailEvent value)?  statusChanged,TResult Function( RatingSavedGameDetailEvent value)?  ratingSaved,TResult Function( SessionLoggedGameDetailEvent value)?  sessionLogged,TResult Function( SessionDeletedGameDetailEvent value)?  sessionDeleted,TResult Function( DeletedGameDetailEvent value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedGameDetailEvent() when started != null:
return started(_that);case RefreshedGameDetailEvent() when refreshed != null:
return refreshed(_that);case StatusChangedGameDetailEvent() when statusChanged != null:
return statusChanged(_that);case RatingSavedGameDetailEvent() when ratingSaved != null:
return ratingSaved(_that);case SessionLoggedGameDetailEvent() when sessionLogged != null:
return sessionLogged(_that);case SessionDeletedGameDetailEvent() when sessionDeleted != null:
return sessionDeleted(_that);case DeletedGameDetailEvent() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedGameDetailEvent value)  started,required TResult Function( RefreshedGameDetailEvent value)  refreshed,required TResult Function( StatusChangedGameDetailEvent value)  statusChanged,required TResult Function( RatingSavedGameDetailEvent value)  ratingSaved,required TResult Function( SessionLoggedGameDetailEvent value)  sessionLogged,required TResult Function( SessionDeletedGameDetailEvent value)  sessionDeleted,required TResult Function( DeletedGameDetailEvent value)  deleted,}){
final _that = this;
switch (_that) {
case StartedGameDetailEvent():
return started(_that);case RefreshedGameDetailEvent():
return refreshed(_that);case StatusChangedGameDetailEvent():
return statusChanged(_that);case RatingSavedGameDetailEvent():
return ratingSaved(_that);case SessionLoggedGameDetailEvent():
return sessionLogged(_that);case SessionDeletedGameDetailEvent():
return sessionDeleted(_that);case DeletedGameDetailEvent():
return deleted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedGameDetailEvent value)?  started,TResult? Function( RefreshedGameDetailEvent value)?  refreshed,TResult? Function( StatusChangedGameDetailEvent value)?  statusChanged,TResult? Function( RatingSavedGameDetailEvent value)?  ratingSaved,TResult? Function( SessionLoggedGameDetailEvent value)?  sessionLogged,TResult? Function( SessionDeletedGameDetailEvent value)?  sessionDeleted,TResult? Function( DeletedGameDetailEvent value)?  deleted,}){
final _that = this;
switch (_that) {
case StartedGameDetailEvent() when started != null:
return started(_that);case RefreshedGameDetailEvent() when refreshed != null:
return refreshed(_that);case StatusChangedGameDetailEvent() when statusChanged != null:
return statusChanged(_that);case RatingSavedGameDetailEvent() when ratingSaved != null:
return ratingSaved(_that);case SessionLoggedGameDetailEvent() when sessionLogged != null:
return sessionLogged(_that);case SessionDeletedGameDetailEvent() when sessionDeleted != null:
return sessionDeleted(_that);case DeletedGameDetailEvent() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int gameId)?  started,TResult Function()?  refreshed,TResult Function( GameStatus status)?  statusChanged,TResult Function( int? rating,  String? review)?  ratingSaved,TResult Function( DateTime date,  int durationMinutes,  int progress,  String? progressNote)?  sessionLogged,TResult Function( int sessionId)?  sessionDeleted,TResult Function()?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedGameDetailEvent() when started != null:
return started(_that.gameId);case RefreshedGameDetailEvent() when refreshed != null:
return refreshed();case StatusChangedGameDetailEvent() when statusChanged != null:
return statusChanged(_that.status);case RatingSavedGameDetailEvent() when ratingSaved != null:
return ratingSaved(_that.rating,_that.review);case SessionLoggedGameDetailEvent() when sessionLogged != null:
return sessionLogged(_that.date,_that.durationMinutes,_that.progress,_that.progressNote);case SessionDeletedGameDetailEvent() when sessionDeleted != null:
return sessionDeleted(_that.sessionId);case DeletedGameDetailEvent() when deleted != null:
return deleted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int gameId)  started,required TResult Function()  refreshed,required TResult Function( GameStatus status)  statusChanged,required TResult Function( int? rating,  String? review)  ratingSaved,required TResult Function( DateTime date,  int durationMinutes,  int progress,  String? progressNote)  sessionLogged,required TResult Function( int sessionId)  sessionDeleted,required TResult Function()  deleted,}) {final _that = this;
switch (_that) {
case StartedGameDetailEvent():
return started(_that.gameId);case RefreshedGameDetailEvent():
return refreshed();case StatusChangedGameDetailEvent():
return statusChanged(_that.status);case RatingSavedGameDetailEvent():
return ratingSaved(_that.rating,_that.review);case SessionLoggedGameDetailEvent():
return sessionLogged(_that.date,_that.durationMinutes,_that.progress,_that.progressNote);case SessionDeletedGameDetailEvent():
return sessionDeleted(_that.sessionId);case DeletedGameDetailEvent():
return deleted();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int gameId)?  started,TResult? Function()?  refreshed,TResult? Function( GameStatus status)?  statusChanged,TResult? Function( int? rating,  String? review)?  ratingSaved,TResult? Function( DateTime date,  int durationMinutes,  int progress,  String? progressNote)?  sessionLogged,TResult? Function( int sessionId)?  sessionDeleted,TResult? Function()?  deleted,}) {final _that = this;
switch (_that) {
case StartedGameDetailEvent() when started != null:
return started(_that.gameId);case RefreshedGameDetailEvent() when refreshed != null:
return refreshed();case StatusChangedGameDetailEvent() when statusChanged != null:
return statusChanged(_that.status);case RatingSavedGameDetailEvent() when ratingSaved != null:
return ratingSaved(_that.rating,_that.review);case SessionLoggedGameDetailEvent() when sessionLogged != null:
return sessionLogged(_that.date,_that.durationMinutes,_that.progress,_that.progressNote);case SessionDeletedGameDetailEvent() when sessionDeleted != null:
return sessionDeleted(_that.sessionId);case DeletedGameDetailEvent() when deleted != null:
return deleted();case _:
  return null;

}
}

}

/// @nodoc


class StartedGameDetailEvent implements GameDetailEvent {
  const StartedGameDetailEvent(this.gameId);
  

 final  int gameId;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedGameDetailEventCopyWith<StartedGameDetailEvent> get copyWith => _$StartedGameDetailEventCopyWithImpl<StartedGameDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedGameDetailEvent&&(identical(other.gameId, gameId) || other.gameId == gameId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId);
}

@override
String toString() {
    return 'GameDetailEvent.started(gameId: $gameId)';
}


}

/// @nodoc
abstract mixin class $StartedGameDetailEventCopyWith<$Res> implements $GameDetailEventCopyWith<$Res> {
  factory $StartedGameDetailEventCopyWith(StartedGameDetailEvent value, $Res Function(StartedGameDetailEvent) _then) = _$StartedGameDetailEventCopyWithImpl;
@useResult
$Res call({
 int gameId
});




}
/// @nodoc
class _$StartedGameDetailEventCopyWithImpl<$Res>
    implements $StartedGameDetailEventCopyWith<$Res> {
  _$StartedGameDetailEventCopyWithImpl(this._self, this._then);

  final StartedGameDetailEvent _self;
  final $Res Function(StartedGameDetailEvent) _then;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = null,}) {
  return _then(StartedGameDetailEvent(
null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshedGameDetailEvent implements GameDetailEvent {
  const RefreshedGameDetailEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshedGameDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailEvent.refreshed()';
}


}




/// @nodoc


class StatusChangedGameDetailEvent implements GameDetailEvent {
  const StatusChangedGameDetailEvent(this.status);
  

 final  GameStatus status;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusChangedGameDetailEventCopyWith<StatusChangedGameDetailEvent> get copyWith => _$StatusChangedGameDetailEventCopyWithImpl<StatusChangedGameDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusChangedGameDetailEvent&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'GameDetailEvent.statusChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class $StatusChangedGameDetailEventCopyWith<$Res> implements $GameDetailEventCopyWith<$Res> {
  factory $StatusChangedGameDetailEventCopyWith(StatusChangedGameDetailEvent value, $Res Function(StatusChangedGameDetailEvent) _then) = _$StatusChangedGameDetailEventCopyWithImpl;
@useResult
$Res call({
 GameStatus status
});




}
/// @nodoc
class _$StatusChangedGameDetailEventCopyWithImpl<$Res>
    implements $StatusChangedGameDetailEventCopyWith<$Res> {
  _$StatusChangedGameDetailEventCopyWithImpl(this._self, this._then);

  final StatusChangedGameDetailEvent _self;
  final $Res Function(StatusChangedGameDetailEvent) _then;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(StatusChangedGameDetailEvent(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,
  ));
}


}

/// @nodoc


class RatingSavedGameDetailEvent implements GameDetailEvent {
  const RatingSavedGameDetailEvent({this.rating, this.review});
  

 final  int? rating;
 final  String? review;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatingSavedGameDetailEventCopyWith<RatingSavedGameDetailEvent> get copyWith => _$RatingSavedGameDetailEventCopyWithImpl<RatingSavedGameDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RatingSavedGameDetailEvent&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.review, review) || other.review == review));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rating,review);
}

@override
String toString() {
    return 'GameDetailEvent.ratingSaved(rating: $rating, review: $review)';
}


}

/// @nodoc
abstract mixin class $RatingSavedGameDetailEventCopyWith<$Res> implements $GameDetailEventCopyWith<$Res> {
  factory $RatingSavedGameDetailEventCopyWith(RatingSavedGameDetailEvent value, $Res Function(RatingSavedGameDetailEvent) _then) = _$RatingSavedGameDetailEventCopyWithImpl;
@useResult
$Res call({
 int? rating, String? review
});




}
/// @nodoc
class _$RatingSavedGameDetailEventCopyWithImpl<$Res>
    implements $RatingSavedGameDetailEventCopyWith<$Res> {
  _$RatingSavedGameDetailEventCopyWithImpl(this._self, this._then);

  final RatingSavedGameDetailEvent _self;
  final $Res Function(RatingSavedGameDetailEvent) _then;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rating = freezed,Object? review = freezed,}) {
  return _then(RatingSavedGameDetailEvent(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SessionLoggedGameDetailEvent implements GameDetailEvent {
  const SessionLoggedGameDetailEvent({required this.date, required this.durationMinutes, required this.progress, this.progressNote});
  

 final  DateTime date;
 final  int durationMinutes;
 final  int progress;
 final  String? progressNote;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionLoggedGameDetailEventCopyWith<SessionLoggedGameDetailEvent> get copyWith => _$SessionLoggedGameDetailEventCopyWithImpl<SessionLoggedGameDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLoggedGameDetailEvent&&(identical(other.date, date) || other.date == date)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.progressNote, progressNote) || other.progressNote == progressNote));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,durationMinutes,progress,progressNote);
}

@override
String toString() {
    return 'GameDetailEvent.sessionLogged(date: $date, durationMinutes: $durationMinutes, progress: $progress, progressNote: $progressNote)';
}


}

/// @nodoc
abstract mixin class $SessionLoggedGameDetailEventCopyWith<$Res> implements $GameDetailEventCopyWith<$Res> {
  factory $SessionLoggedGameDetailEventCopyWith(SessionLoggedGameDetailEvent value, $Res Function(SessionLoggedGameDetailEvent) _then) = _$SessionLoggedGameDetailEventCopyWithImpl;
@useResult
$Res call({
 DateTime date, int durationMinutes, int progress, String? progressNote
});




}
/// @nodoc
class _$SessionLoggedGameDetailEventCopyWithImpl<$Res>
    implements $SessionLoggedGameDetailEventCopyWith<$Res> {
  _$SessionLoggedGameDetailEventCopyWithImpl(this._self, this._then);

  final SessionLoggedGameDetailEvent _self;
  final $Res Function(SessionLoggedGameDetailEvent) _then;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? date = null,Object? durationMinutes = null,Object? progress = null,Object? progressNote = freezed,}) {
  return _then(SessionLoggedGameDetailEvent(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,progressNote: freezed == progressNote ? _self.progressNote : progressNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SessionDeletedGameDetailEvent implements GameDetailEvent {
  const SessionDeletedGameDetailEvent(this.sessionId);
  

 final  int sessionId;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionDeletedGameDetailEventCopyWith<SessionDeletedGameDetailEvent> get copyWith => _$SessionDeletedGameDetailEventCopyWithImpl<SessionDeletedGameDetailEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionDeletedGameDetailEvent&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId);
}

@override
String toString() {
    return 'GameDetailEvent.sessionDeleted(sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class $SessionDeletedGameDetailEventCopyWith<$Res> implements $GameDetailEventCopyWith<$Res> {
  factory $SessionDeletedGameDetailEventCopyWith(SessionDeletedGameDetailEvent value, $Res Function(SessionDeletedGameDetailEvent) _then) = _$SessionDeletedGameDetailEventCopyWithImpl;
@useResult
$Res call({
 int sessionId
});




}
/// @nodoc
class _$SessionDeletedGameDetailEventCopyWithImpl<$Res>
    implements $SessionDeletedGameDetailEventCopyWith<$Res> {
  _$SessionDeletedGameDetailEventCopyWithImpl(this._self, this._then);

  final SessionDeletedGameDetailEvent _self;
  final $Res Function(SessionDeletedGameDetailEvent) _then;

/// Create a copy of GameDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,}) {
  return _then(SessionDeletedGameDetailEvent(
null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeletedGameDetailEvent implements GameDetailEvent {
  const DeletedGameDetailEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedGameDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailEvent.deleted()';
}


}




/// @nodoc
mixin _$GameDetailState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailState()';
}


}

/// @nodoc
class $GameDetailStateCopyWith<$Res>  {
$GameDetailStateCopyWith(GameDetailState _, $Res Function(GameDetailState) __);
}


/// Adds pattern-matching-related methods to [GameDetailState].
extension GameDetailStatePatterns on GameDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GameDetailInitial value)?  initial,TResult Function( GameDetailLoading value)?  loading,TResult Function( GameDetailError value)?  error,TResult Function( GameDetailLoaded value)?  loaded,TResult Function( GameDetailDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GameDetailInitial() when initial != null:
return initial(_that);case GameDetailLoading() when loading != null:
return loading(_that);case GameDetailError() when error != null:
return error(_that);case GameDetailLoaded() when loaded != null:
return loaded(_that);case GameDetailDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GameDetailInitial value)  initial,required TResult Function( GameDetailLoading value)  loading,required TResult Function( GameDetailError value)  error,required TResult Function( GameDetailLoaded value)  loaded,required TResult Function( GameDetailDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case GameDetailInitial():
return initial(_that);case GameDetailLoading():
return loading(_that);case GameDetailError():
return error(_that);case GameDetailLoaded():
return loaded(_that);case GameDetailDeleted():
return deleted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GameDetailInitial value)?  initial,TResult? Function( GameDetailLoading value)?  loading,TResult? Function( GameDetailError value)?  error,TResult? Function( GameDetailLoaded value)?  loaded,TResult? Function( GameDetailDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case GameDetailInitial() when initial != null:
return initial(_that);case GameDetailLoading() when loading != null:
return loading(_that);case GameDetailError() when error != null:
return error(_that);case GameDetailLoaded() when loaded != null:
return loaded(_that);case GameDetailDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( GameEntity game,  List<PlaySessionEntity> sessions,  String? feedback,  bool feedbackIsError,  int feedbackId)?  loaded,TResult Function()?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GameDetailInitial() when initial != null:
return initial();case GameDetailLoading() when loading != null:
return loading();case GameDetailError() when error != null:
return error(_that.failure);case GameDetailLoaded() when loaded != null:
return loaded(_that.game,_that.sessions,_that.feedback,_that.feedbackIsError,_that.feedbackId);case GameDetailDeleted() when deleted != null:
return deleted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( GameEntity game,  List<PlaySessionEntity> sessions,  String? feedback,  bool feedbackIsError,  int feedbackId)  loaded,required TResult Function()  deleted,}) {final _that = this;
switch (_that) {
case GameDetailInitial():
return initial();case GameDetailLoading():
return loading();case GameDetailError():
return error(_that.failure);case GameDetailLoaded():
return loaded(_that.game,_that.sessions,_that.feedback,_that.feedbackIsError,_that.feedbackId);case GameDetailDeleted():
return deleted();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( GameEntity game,  List<PlaySessionEntity> sessions,  String? feedback,  bool feedbackIsError,  int feedbackId)?  loaded,TResult? Function()?  deleted,}) {final _that = this;
switch (_that) {
case GameDetailInitial() when initial != null:
return initial();case GameDetailLoading() when loading != null:
return loading();case GameDetailError() when error != null:
return error(_that.failure);case GameDetailLoaded() when loaded != null:
return loaded(_that.game,_that.sessions,_that.feedback,_that.feedbackIsError,_that.feedbackId);case GameDetailDeleted() when deleted != null:
return deleted();case _:
  return null;

}
}

}

/// @nodoc


class GameDetailInitial implements GameDetailState {
  const GameDetailInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailState.initial()';
}


}




/// @nodoc


class GameDetailLoading implements GameDetailState {
  const GameDetailLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailState.loading()';
}


}




/// @nodoc


class GameDetailError implements GameDetailState {
  const GameDetailError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of GameDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameDetailErrorCopyWith<GameDetailError> get copyWith => _$GameDetailErrorCopyWithImpl<GameDetailError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'GameDetailState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GameDetailErrorCopyWith<$Res> implements $GameDetailStateCopyWith<$Res> {
  factory $GameDetailErrorCopyWith(GameDetailError value, $Res Function(GameDetailError) _then) = _$GameDetailErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$GameDetailErrorCopyWithImpl<$Res>
    implements $GameDetailErrorCopyWith<$Res> {
  _$GameDetailErrorCopyWithImpl(this._self, this._then);

  final GameDetailError _self;
  final $Res Function(GameDetailError) _then;

/// Create a copy of GameDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(GameDetailError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class GameDetailLoaded implements GameDetailState {
  const GameDetailLoaded({required this.game, required  List<PlaySessionEntity> sessions, this.feedback, this.feedbackIsError = false, this.feedbackId = 0}): _sessions = sessions;
  

 final  GameEntity game;
 final  List<PlaySessionEntity> _sessions;
 List<PlaySessionEntity> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

 final  String? feedback;
@JsonKey() final  bool feedbackIsError;
@JsonKey() final  int feedbackId;

/// Create a copy of GameDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameDetailLoadedCopyWith<GameDetailLoaded> get copyWith => _$GameDetailLoadedCopyWithImpl<GameDetailLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailLoaded&&(identical(other.game, game) || other.game == game)&&const DeepCollectionEquality().equals(other.sessions, _sessions)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackIsError, feedbackIsError) || other.feedbackIsError == feedbackIsError)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,game,const DeepCollectionEquality().hash(_sessions),feedback,feedbackIsError,feedbackId);
}

@override
String toString() {
    return 'GameDetailState.loaded(game: $game, sessions: $sessions, feedback: $feedback, feedbackIsError: $feedbackIsError, feedbackId: $feedbackId)';
}


}

/// @nodoc
abstract mixin class $GameDetailLoadedCopyWith<$Res> implements $GameDetailStateCopyWith<$Res> {
  factory $GameDetailLoadedCopyWith(GameDetailLoaded value, $Res Function(GameDetailLoaded) _then) = _$GameDetailLoadedCopyWithImpl;
@useResult
$Res call({
 GameEntity game, List<PlaySessionEntity> sessions, String? feedback, bool feedbackIsError, int feedbackId
});




}
/// @nodoc
class _$GameDetailLoadedCopyWithImpl<$Res>
    implements $GameDetailLoadedCopyWith<$Res> {
  _$GameDetailLoadedCopyWithImpl(this._self, this._then);

  final GameDetailLoaded _self;
  final $Res Function(GameDetailLoaded) _then;

/// Create a copy of GameDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? game = null,Object? sessions = null,Object? feedback = freezed,Object? feedbackIsError = null,Object? feedbackId = null,}) {
  return _then(GameDetailLoaded(
game: null == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as GameEntity,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<PlaySessionEntity>,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackIsError: null == feedbackIsError ? _self.feedbackIsError : feedbackIsError // ignore: cast_nullable_to_non_nullable
as bool,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class GameDetailDeleted implements GameDetailState {
  const GameDetailDeleted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDetailDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameDetailState.deleted()';
}


}




// dart format on
