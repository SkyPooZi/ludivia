// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_form_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameFormEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameFormEvent()';
}


}

/// @nodoc
class $GameFormEventCopyWith<$Res>  {
$GameFormEventCopyWith(GameFormEvent _, $Res Function(GameFormEvent) __);
}


/// Adds pattern-matching-related methods to [GameFormEvent].
extension GameFormEventPatterns on GameFormEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedGameFormEvent value)?  started,TResult Function( SubmittedGameFormEvent value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedGameFormEvent() when started != null:
return started(_that);case SubmittedGameFormEvent() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedGameFormEvent value)  started,required TResult Function( SubmittedGameFormEvent value)  submitted,}){
final _that = this;
switch (_that) {
case StartedGameFormEvent():
return started(_that);case SubmittedGameFormEvent():
return submitted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedGameFormEvent value)?  started,TResult? Function( SubmittedGameFormEvent value)?  submitted,}){
final _that = this;
switch (_that) {
case StartedGameFormEvent() when started != null:
return started(_that);case SubmittedGameFormEvent() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? gameId)?  started,TResult Function( GameEntity draft,  String? newCoverSourcePath)?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedGameFormEvent() when started != null:
return started(_that.gameId);case SubmittedGameFormEvent() when submitted != null:
return submitted(_that.draft,_that.newCoverSourcePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? gameId)  started,required TResult Function( GameEntity draft,  String? newCoverSourcePath)  submitted,}) {final _that = this;
switch (_that) {
case StartedGameFormEvent():
return started(_that.gameId);case SubmittedGameFormEvent():
return submitted(_that.draft,_that.newCoverSourcePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? gameId)?  started,TResult? Function( GameEntity draft,  String? newCoverSourcePath)?  submitted,}) {final _that = this;
switch (_that) {
case StartedGameFormEvent() when started != null:
return started(_that.gameId);case SubmittedGameFormEvent() when submitted != null:
return submitted(_that.draft,_that.newCoverSourcePath);case _:
  return null;

}
}

}

/// @nodoc


class StartedGameFormEvent implements GameFormEvent {
  const StartedGameFormEvent({this.gameId});
  

 final  int? gameId;

/// Create a copy of GameFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartedGameFormEventCopyWith<StartedGameFormEvent> get copyWith => _$StartedGameFormEventCopyWithImpl<StartedGameFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedGameFormEvent&&(identical(other.gameId, gameId) || other.gameId == gameId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId);
}

@override
String toString() {
    return 'GameFormEvent.started(gameId: $gameId)';
}


}

/// @nodoc
abstract mixin class $StartedGameFormEventCopyWith<$Res> implements $GameFormEventCopyWith<$Res> {
  factory $StartedGameFormEventCopyWith(StartedGameFormEvent value, $Res Function(StartedGameFormEvent) _then) = _$StartedGameFormEventCopyWithImpl;
@useResult
$Res call({
 int? gameId
});




}
/// @nodoc
class _$StartedGameFormEventCopyWithImpl<$Res>
    implements $StartedGameFormEventCopyWith<$Res> {
  _$StartedGameFormEventCopyWithImpl(this._self, this._then);

  final StartedGameFormEvent _self;
  final $Res Function(StartedGameFormEvent) _then;

/// Create a copy of GameFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = freezed,}) {
  return _then(StartedGameFormEvent(
gameId: freezed == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class SubmittedGameFormEvent implements GameFormEvent {
  const SubmittedGameFormEvent({required this.draft, this.newCoverSourcePath});
  

 final  GameEntity draft;
 final  String? newCoverSourcePath;

/// Create a copy of GameFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmittedGameFormEventCopyWith<SubmittedGameFormEvent> get copyWith => _$SubmittedGameFormEventCopyWithImpl<SubmittedGameFormEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmittedGameFormEvent&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.newCoverSourcePath, newCoverSourcePath) || other.newCoverSourcePath == newCoverSourcePath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft,newCoverSourcePath);
}

@override
String toString() {
    return 'GameFormEvent.submitted(draft: $draft, newCoverSourcePath: $newCoverSourcePath)';
}


}

/// @nodoc
abstract mixin class $SubmittedGameFormEventCopyWith<$Res> implements $GameFormEventCopyWith<$Res> {
  factory $SubmittedGameFormEventCopyWith(SubmittedGameFormEvent value, $Res Function(SubmittedGameFormEvent) _then) = _$SubmittedGameFormEventCopyWithImpl;
@useResult
$Res call({
 GameEntity draft, String? newCoverSourcePath
});




}
/// @nodoc
class _$SubmittedGameFormEventCopyWithImpl<$Res>
    implements $SubmittedGameFormEventCopyWith<$Res> {
  _$SubmittedGameFormEventCopyWithImpl(this._self, this._then);

  final SubmittedGameFormEvent _self;
  final $Res Function(SubmittedGameFormEvent) _then;

/// Create a copy of GameFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? newCoverSourcePath = freezed,}) {
  return _then(SubmittedGameFormEvent(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as GameEntity,newCoverSourcePath: freezed == newCoverSourcePath ? _self.newCoverSourcePath : newCoverSourcePath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$GameFormState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameFormState()';
}


}

/// @nodoc
class $GameFormStateCopyWith<$Res>  {
$GameFormStateCopyWith(GameFormState _, $Res Function(GameFormState) __);
}


/// Adds pattern-matching-related methods to [GameFormState].
extension GameFormStatePatterns on GameFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GameFormInitial value)?  initial,TResult Function( GameFormLoading value)?  loading,TResult Function( GameFormError value)?  error,TResult Function( GameFormLoaded value)?  loaded,TResult Function( GameFormSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GameFormInitial() when initial != null:
return initial(_that);case GameFormLoading() when loading != null:
return loading(_that);case GameFormError() when error != null:
return error(_that);case GameFormLoaded() when loaded != null:
return loaded(_that);case GameFormSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GameFormInitial value)  initial,required TResult Function( GameFormLoading value)  loading,required TResult Function( GameFormError value)  error,required TResult Function( GameFormLoaded value)  loaded,required TResult Function( GameFormSaved value)  saved,}){
final _that = this;
switch (_that) {
case GameFormInitial():
return initial(_that);case GameFormLoading():
return loading(_that);case GameFormError():
return error(_that);case GameFormLoaded():
return loaded(_that);case GameFormSaved():
return saved(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GameFormInitial value)?  initial,TResult? Function( GameFormLoading value)?  loading,TResult? Function( GameFormError value)?  error,TResult? Function( GameFormLoaded value)?  loaded,TResult? Function( GameFormSaved value)?  saved,}){
final _that = this;
switch (_that) {
case GameFormInitial() when initial != null:
return initial(_that);case GameFormLoading() when loading != null:
return loading(_that);case GameFormError() when error != null:
return error(_that);case GameFormLoaded() when loaded != null:
return loaded(_that);case GameFormSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( GameEntity? game,  bool saving,  String? errorMessage,  int errorId,  int loadId)?  loaded,TResult Function( bool isEdit)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GameFormInitial() when initial != null:
return initial();case GameFormLoading() when loading != null:
return loading();case GameFormError() when error != null:
return error(_that.failure);case GameFormLoaded() when loaded != null:
return loaded(_that.game,_that.saving,_that.errorMessage,_that.errorId,_that.loadId);case GameFormSaved() when saved != null:
return saved(_that.isEdit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( GameEntity? game,  bool saving,  String? errorMessage,  int errorId,  int loadId)  loaded,required TResult Function( bool isEdit)  saved,}) {final _that = this;
switch (_that) {
case GameFormInitial():
return initial();case GameFormLoading():
return loading();case GameFormError():
return error(_that.failure);case GameFormLoaded():
return loaded(_that.game,_that.saving,_that.errorMessage,_that.errorId,_that.loadId);case GameFormSaved():
return saved(_that.isEdit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( GameEntity? game,  bool saving,  String? errorMessage,  int errorId,  int loadId)?  loaded,TResult? Function( bool isEdit)?  saved,}) {final _that = this;
switch (_that) {
case GameFormInitial() when initial != null:
return initial();case GameFormLoading() when loading != null:
return loading();case GameFormError() when error != null:
return error(_that.failure);case GameFormLoaded() when loaded != null:
return loaded(_that.game,_that.saving,_that.errorMessage,_that.errorId,_that.loadId);case GameFormSaved() when saved != null:
return saved(_that.isEdit);case _:
  return null;

}
}

}

/// @nodoc


class GameFormInitial implements GameFormState {
  const GameFormInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameFormState.initial()';
}


}




/// @nodoc


class GameFormLoading implements GameFormState {
  const GameFormLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameFormState.loading()';
}


}




/// @nodoc


class GameFormError implements GameFormState {
  const GameFormError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameFormErrorCopyWith<GameFormError> get copyWith => _$GameFormErrorCopyWithImpl<GameFormError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'GameFormState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GameFormErrorCopyWith<$Res> implements $GameFormStateCopyWith<$Res> {
  factory $GameFormErrorCopyWith(GameFormError value, $Res Function(GameFormError) _then) = _$GameFormErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$GameFormErrorCopyWithImpl<$Res>
    implements $GameFormErrorCopyWith<$Res> {
  _$GameFormErrorCopyWithImpl(this._self, this._then);

  final GameFormError _self;
  final $Res Function(GameFormError) _then;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(GameFormError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class GameFormLoaded implements GameFormState {
  const GameFormLoaded({this.game, this.saving = false, this.errorMessage, this.errorId = 0, this.loadId = 0});
  

 final  GameEntity? game;
@JsonKey() final  bool saving;
 final  String? errorMessage;
@JsonKey() final  int errorId;
@JsonKey() final  int loadId;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameFormLoadedCopyWith<GameFormLoaded> get copyWith => _$GameFormLoadedCopyWithImpl<GameFormLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormLoaded&&(identical(other.game, game) || other.game == game)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.errorId, errorId) || other.errorId == errorId)&&(identical(other.loadId, loadId) || other.loadId == loadId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,game,saving,errorMessage,errorId,loadId);
}

@override
String toString() {
    return 'GameFormState.loaded(game: $game, saving: $saving, errorMessage: $errorMessage, errorId: $errorId, loadId: $loadId)';
}


}

/// @nodoc
abstract mixin class $GameFormLoadedCopyWith<$Res> implements $GameFormStateCopyWith<$Res> {
  factory $GameFormLoadedCopyWith(GameFormLoaded value, $Res Function(GameFormLoaded) _then) = _$GameFormLoadedCopyWithImpl;
@useResult
$Res call({
 GameEntity? game, bool saving, String? errorMessage, int errorId, int loadId
});




}
/// @nodoc
class _$GameFormLoadedCopyWithImpl<$Res>
    implements $GameFormLoadedCopyWith<$Res> {
  _$GameFormLoadedCopyWithImpl(this._self, this._then);

  final GameFormLoaded _self;
  final $Res Function(GameFormLoaded) _then;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? game = freezed,Object? saving = null,Object? errorMessage = freezed,Object? errorId = null,Object? loadId = null,}) {
  return _then(GameFormLoaded(
game: freezed == game ? _self.game : game // ignore: cast_nullable_to_non_nullable
as GameEntity?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as int,loadId: null == loadId ? _self.loadId : loadId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class GameFormSaved implements GameFormState {
  const GameFormSaved({required this.isEdit});
  

 final  bool isEdit;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameFormSavedCopyWith<GameFormSaved> get copyWith => _$GameFormSavedCopyWithImpl<GameFormSaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameFormSaved&&(identical(other.isEdit, isEdit) || other.isEdit == isEdit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isEdit);
}

@override
String toString() {
    return 'GameFormState.saved(isEdit: $isEdit)';
}


}

/// @nodoc
abstract mixin class $GameFormSavedCopyWith<$Res> implements $GameFormStateCopyWith<$Res> {
  factory $GameFormSavedCopyWith(GameFormSaved value, $Res Function(GameFormSaved) _then) = _$GameFormSavedCopyWithImpl;
@useResult
$Res call({
 bool isEdit
});




}
/// @nodoc
class _$GameFormSavedCopyWithImpl<$Res>
    implements $GameFormSavedCopyWith<$Res> {
  _$GameFormSavedCopyWithImpl(this._self, this._then);

  final GameFormSaved _self;
  final $Res Function(GameFormSaved) _then;

/// Create a copy of GameFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isEdit = null,}) {
  return _then(GameFormSaved(
isEdit: null == isEdit ? _self.isEdit : isEdit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
