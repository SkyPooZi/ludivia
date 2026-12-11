// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'steam_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SteamEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamEvent()';
}


}

/// @nodoc
class $SteamEventCopyWith<$Res>  {
$SteamEventCopyWith(SteamEvent _, $Res Function(SteamEvent) __);
}


/// Adds pattern-matching-related methods to [SteamEvent].
extension SteamEventPatterns on SteamEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedSteamEvent value)?  started,TResult Function( CredentialsSubmittedSteamEvent value)?  credentialsSubmitted,TResult Function( ImportRequestedSteamEvent value)?  importRequested,TResult Function( DisconnectedSteamEvent value)?  disconnected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedSteamEvent() when started != null:
return started(_that);case CredentialsSubmittedSteamEvent() when credentialsSubmitted != null:
return credentialsSubmitted(_that);case ImportRequestedSteamEvent() when importRequested != null:
return importRequested(_that);case DisconnectedSteamEvent() when disconnected != null:
return disconnected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedSteamEvent value)  started,required TResult Function( CredentialsSubmittedSteamEvent value)  credentialsSubmitted,required TResult Function( ImportRequestedSteamEvent value)  importRequested,required TResult Function( DisconnectedSteamEvent value)  disconnected,}){
final _that = this;
switch (_that) {
case StartedSteamEvent():
return started(_that);case CredentialsSubmittedSteamEvent():
return credentialsSubmitted(_that);case ImportRequestedSteamEvent():
return importRequested(_that);case DisconnectedSteamEvent():
return disconnected(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedSteamEvent value)?  started,TResult? Function( CredentialsSubmittedSteamEvent value)?  credentialsSubmitted,TResult? Function( ImportRequestedSteamEvent value)?  importRequested,TResult? Function( DisconnectedSteamEvent value)?  disconnected,}){
final _that = this;
switch (_that) {
case StartedSteamEvent() when started != null:
return started(_that);case CredentialsSubmittedSteamEvent() when credentialsSubmitted != null:
return credentialsSubmitted(_that);case ImportRequestedSteamEvent() when importRequested != null:
return importRequested(_that);case DisconnectedSteamEvent() when disconnected != null:
return disconnected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String steamId,  String apiKey,  bool importAfter)?  credentialsSubmitted,TResult Function()?  importRequested,TResult Function()?  disconnected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedSteamEvent() when started != null:
return started();case CredentialsSubmittedSteamEvent() when credentialsSubmitted != null:
return credentialsSubmitted(_that.steamId,_that.apiKey,_that.importAfter);case ImportRequestedSteamEvent() when importRequested != null:
return importRequested();case DisconnectedSteamEvent() when disconnected != null:
return disconnected();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String steamId,  String apiKey,  bool importAfter)  credentialsSubmitted,required TResult Function()  importRequested,required TResult Function()  disconnected,}) {final _that = this;
switch (_that) {
case StartedSteamEvent():
return started();case CredentialsSubmittedSteamEvent():
return credentialsSubmitted(_that.steamId,_that.apiKey,_that.importAfter);case ImportRequestedSteamEvent():
return importRequested();case DisconnectedSteamEvent():
return disconnected();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String steamId,  String apiKey,  bool importAfter)?  credentialsSubmitted,TResult? Function()?  importRequested,TResult? Function()?  disconnected,}) {final _that = this;
switch (_that) {
case StartedSteamEvent() when started != null:
return started();case CredentialsSubmittedSteamEvent() when credentialsSubmitted != null:
return credentialsSubmitted(_that.steamId,_that.apiKey,_that.importAfter);case ImportRequestedSteamEvent() when importRequested != null:
return importRequested();case DisconnectedSteamEvent() when disconnected != null:
return disconnected();case _:
  return null;

}
}

}

/// @nodoc


class StartedSteamEvent implements SteamEvent {
  const StartedSteamEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedSteamEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamEvent.started()';
}


}




/// @nodoc


class CredentialsSubmittedSteamEvent implements SteamEvent {
  const CredentialsSubmittedSteamEvent({required this.steamId, required this.apiKey, this.importAfter = false});
  

 final  String steamId;
 final  String apiKey;
@JsonKey() final  bool importAfter;

/// Create a copy of SteamEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CredentialsSubmittedSteamEventCopyWith<CredentialsSubmittedSteamEvent> get copyWith => _$CredentialsSubmittedSteamEventCopyWithImpl<CredentialsSubmittedSteamEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CredentialsSubmittedSteamEvent&&(identical(other.steamId, steamId) || other.steamId == steamId)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&(identical(other.importAfter, importAfter) || other.importAfter == importAfter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,steamId,apiKey,importAfter);
}

@override
String toString() {
    return 'SteamEvent.credentialsSubmitted(steamId: $steamId, apiKey: $apiKey, importAfter: $importAfter)';
}


}

/// @nodoc
abstract mixin class $CredentialsSubmittedSteamEventCopyWith<$Res> implements $SteamEventCopyWith<$Res> {
  factory $CredentialsSubmittedSteamEventCopyWith(CredentialsSubmittedSteamEvent value, $Res Function(CredentialsSubmittedSteamEvent) _then) = _$CredentialsSubmittedSteamEventCopyWithImpl;
@useResult
$Res call({
 String steamId, String apiKey, bool importAfter
});




}
/// @nodoc
class _$CredentialsSubmittedSteamEventCopyWithImpl<$Res>
    implements $CredentialsSubmittedSteamEventCopyWith<$Res> {
  _$CredentialsSubmittedSteamEventCopyWithImpl(this._self, this._then);

  final CredentialsSubmittedSteamEvent _self;
  final $Res Function(CredentialsSubmittedSteamEvent) _then;

/// Create a copy of SteamEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? steamId = null,Object? apiKey = null,Object? importAfter = null,}) {
  return _then(CredentialsSubmittedSteamEvent(
steamId: null == steamId ? _self.steamId : steamId // ignore: cast_nullable_to_non_nullable
as String,apiKey: null == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String,importAfter: null == importAfter ? _self.importAfter : importAfter // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ImportRequestedSteamEvent implements SteamEvent {
  const ImportRequestedSteamEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportRequestedSteamEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamEvent.importRequested()';
}


}




/// @nodoc


class DisconnectedSteamEvent implements SteamEvent {
  const DisconnectedSteamEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DisconnectedSteamEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamEvent.disconnected()';
}


}




/// @nodoc
mixin _$SteamState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamState()';
}


}

/// @nodoc
class $SteamStateCopyWith<$Res>  {
$SteamStateCopyWith(SteamState _, $Res Function(SteamState) __);
}


/// Adds pattern-matching-related methods to [SteamState].
extension SteamStatePatterns on SteamState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SteamInitial value)?  initial,TResult Function( SteamLoading value)?  loading,TResult Function( SteamError value)?  error,TResult Function( SteamLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SteamInitial() when initial != null:
return initial(_that);case SteamLoading() when loading != null:
return loading(_that);case SteamError() when error != null:
return error(_that);case SteamLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SteamInitial value)  initial,required TResult Function( SteamLoading value)  loading,required TResult Function( SteamError value)  error,required TResult Function( SteamLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case SteamInitial():
return initial(_that);case SteamLoading():
return loading(_that);case SteamError():
return error(_that);case SteamLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SteamInitial value)?  initial,TResult? Function( SteamLoading value)?  loading,TResult? Function( SteamError value)?  error,TResult? Function( SteamLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case SteamInitial() when initial != null:
return initial(_that);case SteamLoading() when loading != null:
return loading(_that);case SteamError() when error != null:
return error(_that);case SteamLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( SteamCredentialsEntity? credentials,  DateTime? lastImportAt,  bool importing,  bool saving,  SteamImportResultEntity? result,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SteamInitial() when initial != null:
return initial();case SteamLoading() when loading != null:
return loading();case SteamError() when error != null:
return error(_that.failure);case SteamLoaded() when loaded != null:
return loaded(_that.credentials,_that.lastImportAt,_that.importing,_that.saving,_that.result,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( SteamCredentialsEntity? credentials,  DateTime? lastImportAt,  bool importing,  bool saving,  SteamImportResultEntity? result,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)  loaded,}) {final _that = this;
switch (_that) {
case SteamInitial():
return initial();case SteamLoading():
return loading();case SteamError():
return error(_that.failure);case SteamLoaded():
return loaded(_that.credentials,_that.lastImportAt,_that.importing,_that.saving,_that.result,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( SteamCredentialsEntity? credentials,  DateTime? lastImportAt,  bool importing,  bool saving,  SteamImportResultEntity? result,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)?  loaded,}) {final _that = this;
switch (_that) {
case SteamInitial() when initial != null:
return initial();case SteamLoading() when loading != null:
return loading();case SteamError() when error != null:
return error(_that.failure);case SteamLoaded() when loaded != null:
return loaded(_that.credentials,_that.lastImportAt,_that.importing,_that.saving,_that.result,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class SteamInitial implements SteamState {
  const SteamInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamState.initial()';
}


}




/// @nodoc


class SteamLoading implements SteamState {
  const SteamLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SteamState.loading()';
}


}




/// @nodoc


class SteamError implements SteamState {
  const SteamError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of SteamState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SteamErrorCopyWith<SteamError> get copyWith => _$SteamErrorCopyWithImpl<SteamError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'SteamState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SteamErrorCopyWith<$Res> implements $SteamStateCopyWith<$Res> {
  factory $SteamErrorCopyWith(SteamError value, $Res Function(SteamError) _then) = _$SteamErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$SteamErrorCopyWithImpl<$Res>
    implements $SteamErrorCopyWith<$Res> {
  _$SteamErrorCopyWithImpl(this._self, this._then);

  final SteamError _self;
  final $Res Function(SteamError) _then;

/// Create a copy of SteamState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(SteamError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class SteamLoaded implements SteamState {
  const SteamLoaded({this.credentials, this.lastImportAt, this.importing = false, this.saving = false, this.result, this.feedback, this.feedbackIsError = false, this.feedbackId = 0, this.errorMessage});
  

 final  SteamCredentialsEntity? credentials;
 final  DateTime? lastImportAt;
@JsonKey() final  bool importing;
@JsonKey() final  bool saving;
 final  SteamImportResultEntity? result;
 final  String? feedback;
@JsonKey() final  bool feedbackIsError;
@JsonKey() final  int feedbackId;
 final  String? errorMessage;

/// Create a copy of SteamState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SteamLoadedCopyWith<SteamLoaded> get copyWith => _$SteamLoadedCopyWithImpl<SteamLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SteamLoaded&&(identical(other.credentials, credentials) || other.credentials == credentials)&&(identical(other.lastImportAt, lastImportAt) || other.lastImportAt == lastImportAt)&&(identical(other.importing, importing) || other.importing == importing)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.result, result) || other.result == result)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackIsError, feedbackIsError) || other.feedbackIsError == feedbackIsError)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,credentials,lastImportAt,importing,saving,result,feedback,feedbackIsError,feedbackId,errorMessage);
}

@override
String toString() {
    return 'SteamState.loaded(credentials: $credentials, lastImportAt: $lastImportAt, importing: $importing, saving: $saving, result: $result, feedback: $feedback, feedbackIsError: $feedbackIsError, feedbackId: $feedbackId, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SteamLoadedCopyWith<$Res> implements $SteamStateCopyWith<$Res> {
  factory $SteamLoadedCopyWith(SteamLoaded value, $Res Function(SteamLoaded) _then) = _$SteamLoadedCopyWithImpl;
@useResult
$Res call({
 SteamCredentialsEntity? credentials, DateTime? lastImportAt, bool importing, bool saving, SteamImportResultEntity? result, String? feedback, bool feedbackIsError, int feedbackId, String? errorMessage
});




}
/// @nodoc
class _$SteamLoadedCopyWithImpl<$Res>
    implements $SteamLoadedCopyWith<$Res> {
  _$SteamLoadedCopyWithImpl(this._self, this._then);

  final SteamLoaded _self;
  final $Res Function(SteamLoaded) _then;

/// Create a copy of SteamState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? credentials = freezed,Object? lastImportAt = freezed,Object? importing = null,Object? saving = null,Object? result = freezed,Object? feedback = freezed,Object? feedbackIsError = null,Object? feedbackId = null,Object? errorMessage = freezed,}) {
  return _then(SteamLoaded(
credentials: freezed == credentials ? _self.credentials : credentials // ignore: cast_nullable_to_non_nullable
as SteamCredentialsEntity?,lastImportAt: freezed == lastImportAt ? _self.lastImportAt : lastImportAt // ignore: cast_nullable_to_non_nullable
as DateTime?,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as SteamImportResultEntity?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackIsError: null == feedbackIsError ? _self.feedbackIsError : feedbackIsError // ignore: cast_nullable_to_non_nullable
as bool,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
