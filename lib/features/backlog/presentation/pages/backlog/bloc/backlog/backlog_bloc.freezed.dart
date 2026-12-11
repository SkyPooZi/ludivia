// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backlog_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BacklogEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogEvent()';
}


}

/// @nodoc
class $BacklogEventCopyWith<$Res>  {
$BacklogEventCopyWith(BacklogEvent _, $Res Function(BacklogEvent) __);
}


/// Adds pattern-matching-related methods to [BacklogEvent].
extension BacklogEventPatterns on BacklogEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedBacklogEvent value)?  started,TResult Function( RefreshedBacklogEvent value)?  refreshed,TResult Function( ShuffledBacklogEvent value)?  shuffled,TResult Function( StartPressedBacklogEvent value)?  startPressed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedBacklogEvent() when started != null:
return started(_that);case RefreshedBacklogEvent() when refreshed != null:
return refreshed(_that);case ShuffledBacklogEvent() when shuffled != null:
return shuffled(_that);case StartPressedBacklogEvent() when startPressed != null:
return startPressed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedBacklogEvent value)  started,required TResult Function( RefreshedBacklogEvent value)  refreshed,required TResult Function( ShuffledBacklogEvent value)  shuffled,required TResult Function( StartPressedBacklogEvent value)  startPressed,}){
final _that = this;
switch (_that) {
case StartedBacklogEvent():
return started(_that);case RefreshedBacklogEvent():
return refreshed(_that);case ShuffledBacklogEvent():
return shuffled(_that);case StartPressedBacklogEvent():
return startPressed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedBacklogEvent value)?  started,TResult? Function( RefreshedBacklogEvent value)?  refreshed,TResult? Function( ShuffledBacklogEvent value)?  shuffled,TResult? Function( StartPressedBacklogEvent value)?  startPressed,}){
final _that = this;
switch (_that) {
case StartedBacklogEvent() when started != null:
return started(_that);case RefreshedBacklogEvent() when refreshed != null:
return refreshed(_that);case ShuffledBacklogEvent() when shuffled != null:
return shuffled(_that);case StartPressedBacklogEvent() when startPressed != null:
return startPressed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function()?  shuffled,TResult Function( int gameId)?  startPressed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedBacklogEvent() when started != null:
return started();case RefreshedBacklogEvent() when refreshed != null:
return refreshed();case ShuffledBacklogEvent() when shuffled != null:
return shuffled();case StartPressedBacklogEvent() when startPressed != null:
return startPressed(_that.gameId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function()  shuffled,required TResult Function( int gameId)  startPressed,}) {final _that = this;
switch (_that) {
case StartedBacklogEvent():
return started();case RefreshedBacklogEvent():
return refreshed();case ShuffledBacklogEvent():
return shuffled();case StartPressedBacklogEvent():
return startPressed(_that.gameId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function()?  shuffled,TResult? Function( int gameId)?  startPressed,}) {final _that = this;
switch (_that) {
case StartedBacklogEvent() when started != null:
return started();case RefreshedBacklogEvent() when refreshed != null:
return refreshed();case ShuffledBacklogEvent() when shuffled != null:
return shuffled();case StartPressedBacklogEvent() when startPressed != null:
return startPressed(_that.gameId);case _:
  return null;

}
}

}

/// @nodoc


class StartedBacklogEvent implements BacklogEvent {
  const StartedBacklogEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedBacklogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogEvent.started()';
}


}




/// @nodoc


class RefreshedBacklogEvent implements BacklogEvent {
  const RefreshedBacklogEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshedBacklogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogEvent.refreshed()';
}


}




/// @nodoc


class ShuffledBacklogEvent implements BacklogEvent {
  const ShuffledBacklogEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShuffledBacklogEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogEvent.shuffled()';
}


}




/// @nodoc


class StartPressedBacklogEvent implements BacklogEvent {
  const StartPressedBacklogEvent(this.gameId);
  

 final  int gameId;

/// Create a copy of BacklogEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartPressedBacklogEventCopyWith<StartPressedBacklogEvent> get copyWith => _$StartPressedBacklogEventCopyWithImpl<StartPressedBacklogEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartPressedBacklogEvent&&(identical(other.gameId, gameId) || other.gameId == gameId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId);
}

@override
String toString() {
    return 'BacklogEvent.startPressed(gameId: $gameId)';
}


}

/// @nodoc
abstract mixin class $StartPressedBacklogEventCopyWith<$Res> implements $BacklogEventCopyWith<$Res> {
  factory $StartPressedBacklogEventCopyWith(StartPressedBacklogEvent value, $Res Function(StartPressedBacklogEvent) _then) = _$StartPressedBacklogEventCopyWithImpl;
@useResult
$Res call({
 int gameId
});




}
/// @nodoc
class _$StartPressedBacklogEventCopyWithImpl<$Res>
    implements $StartPressedBacklogEventCopyWith<$Res> {
  _$StartPressedBacklogEventCopyWithImpl(this._self, this._then);

  final StartPressedBacklogEvent _self;
  final $Res Function(StartPressedBacklogEvent) _then;

/// Create a copy of BacklogEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = null,}) {
  return _then(StartPressedBacklogEvent(
null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BacklogState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogState()';
}


}

/// @nodoc
class $BacklogStateCopyWith<$Res>  {
$BacklogStateCopyWith(BacklogState _, $Res Function(BacklogState) __);
}


/// Adds pattern-matching-related methods to [BacklogState].
extension BacklogStatePatterns on BacklogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BacklogInitial value)?  initial,TResult Function( BacklogLoading value)?  loading,TResult Function( BacklogError value)?  error,TResult Function( BacklogLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BacklogInitial() when initial != null:
return initial(_that);case BacklogLoading() when loading != null:
return loading(_that);case BacklogError() when error != null:
return error(_that);case BacklogLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BacklogInitial value)  initial,required TResult Function( BacklogLoading value)  loading,required TResult Function( BacklogError value)  error,required TResult Function( BacklogLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case BacklogInitial():
return initial(_that);case BacklogLoading():
return loading(_that);case BacklogError():
return error(_that);case BacklogLoaded():
return loaded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BacklogInitial value)?  initial,TResult? Function( BacklogLoading value)?  loading,TResult? Function( BacklogError value)?  error,TResult? Function( BacklogLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case BacklogInitial() when initial != null:
return initial(_that);case BacklogLoading() when loading != null:
return loading(_that);case BacklogError() when error != null:
return error(_that);case BacklogLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( BacklogEntity backlog,  int? startedGameId,  int startedToken,  String? feedback,  int feedbackId)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BacklogInitial() when initial != null:
return initial();case BacklogLoading() when loading != null:
return loading();case BacklogError() when error != null:
return error(_that.failure);case BacklogLoaded() when loaded != null:
return loaded(_that.backlog,_that.startedGameId,_that.startedToken,_that.feedback,_that.feedbackId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( BacklogEntity backlog,  int? startedGameId,  int startedToken,  String? feedback,  int feedbackId)  loaded,}) {final _that = this;
switch (_that) {
case BacklogInitial():
return initial();case BacklogLoading():
return loading();case BacklogError():
return error(_that.failure);case BacklogLoaded():
return loaded(_that.backlog,_that.startedGameId,_that.startedToken,_that.feedback,_that.feedbackId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( BacklogEntity backlog,  int? startedGameId,  int startedToken,  String? feedback,  int feedbackId)?  loaded,}) {final _that = this;
switch (_that) {
case BacklogInitial() when initial != null:
return initial();case BacklogLoading() when loading != null:
return loading();case BacklogError() when error != null:
return error(_that.failure);case BacklogLoaded() when loaded != null:
return loaded(_that.backlog,_that.startedGameId,_that.startedToken,_that.feedback,_that.feedbackId);case _:
  return null;

}
}

}

/// @nodoc


class BacklogInitial implements BacklogState {
  const BacklogInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogState.initial()';
}


}




/// @nodoc


class BacklogLoading implements BacklogState {
  const BacklogLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BacklogState.loading()';
}


}




/// @nodoc


class BacklogError implements BacklogState {
  const BacklogError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of BacklogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BacklogErrorCopyWith<BacklogError> get copyWith => _$BacklogErrorCopyWithImpl<BacklogError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'BacklogState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $BacklogErrorCopyWith<$Res> implements $BacklogStateCopyWith<$Res> {
  factory $BacklogErrorCopyWith(BacklogError value, $Res Function(BacklogError) _then) = _$BacklogErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$BacklogErrorCopyWithImpl<$Res>
    implements $BacklogErrorCopyWith<$Res> {
  _$BacklogErrorCopyWithImpl(this._self, this._then);

  final BacklogError _self;
  final $Res Function(BacklogError) _then;

/// Create a copy of BacklogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(BacklogError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class BacklogLoaded implements BacklogState {
  const BacklogLoaded({required this.backlog, this.startedGameId, this.startedToken = 0, this.feedback, this.feedbackId = 0});
  

 final  BacklogEntity backlog;
 final  int? startedGameId;
@JsonKey() final  int startedToken;
 final  String? feedback;
@JsonKey() final  int feedbackId;

/// Create a copy of BacklogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BacklogLoadedCopyWith<BacklogLoaded> get copyWith => _$BacklogLoadedCopyWithImpl<BacklogLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogLoaded&&(identical(other.backlog, backlog) || other.backlog == backlog)&&(identical(other.startedGameId, startedGameId) || other.startedGameId == startedGameId)&&(identical(other.startedToken, startedToken) || other.startedToken == startedToken)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,backlog,startedGameId,startedToken,feedback,feedbackId);
}

@override
String toString() {
    return 'BacklogState.loaded(backlog: $backlog, startedGameId: $startedGameId, startedToken: $startedToken, feedback: $feedback, feedbackId: $feedbackId)';
}


}

/// @nodoc
abstract mixin class $BacklogLoadedCopyWith<$Res> implements $BacklogStateCopyWith<$Res> {
  factory $BacklogLoadedCopyWith(BacklogLoaded value, $Res Function(BacklogLoaded) _then) = _$BacklogLoadedCopyWithImpl;
@useResult
$Res call({
 BacklogEntity backlog, int? startedGameId, int startedToken, String? feedback, int feedbackId
});




}
/// @nodoc
class _$BacklogLoadedCopyWithImpl<$Res>
    implements $BacklogLoadedCopyWith<$Res> {
  _$BacklogLoadedCopyWithImpl(this._self, this._then);

  final BacklogLoaded _self;
  final $Res Function(BacklogLoaded) _then;

/// Create a copy of BacklogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? backlog = null,Object? startedGameId = freezed,Object? startedToken = null,Object? feedback = freezed,Object? feedbackId = null,}) {
  return _then(BacklogLoaded(
backlog: null == backlog ? _self.backlog : backlog // ignore: cast_nullable_to_non_nullable
as BacklogEntity,startedGameId: freezed == startedGameId ? _self.startedGameId : startedGameId // ignore: cast_nullable_to_non_nullable
as int?,startedToken: null == startedToken ? _self.startedToken : startedToken // ignore: cast_nullable_to_non_nullable
as int,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
