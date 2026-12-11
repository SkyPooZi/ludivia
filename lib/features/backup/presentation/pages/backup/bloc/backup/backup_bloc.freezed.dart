// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent()';
}


}

/// @nodoc
class $BackupEventCopyWith<$Res>  {
$BackupEventCopyWith(BackupEvent _, $Res Function(BackupEvent) __);
}


/// Adds pattern-matching-related methods to [BackupEvent].
extension BackupEventPatterns on BackupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedBackupEvent value)?  started,TResult Function( SignInSubmittedBackupEvent value)?  signInSubmitted,TResult Function( RegisterSubmittedBackupEvent value)?  registerSubmitted,TResult Function( SignOutPressedBackupEvent value)?  signOutPressed,TResult Function( UploadPressedBackupEvent value)?  uploadPressed,TResult Function( RestorePressedBackupEvent value)?  restorePressed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedBackupEvent() when started != null:
return started(_that);case SignInSubmittedBackupEvent() when signInSubmitted != null:
return signInSubmitted(_that);case RegisterSubmittedBackupEvent() when registerSubmitted != null:
return registerSubmitted(_that);case SignOutPressedBackupEvent() when signOutPressed != null:
return signOutPressed(_that);case UploadPressedBackupEvent() when uploadPressed != null:
return uploadPressed(_that);case RestorePressedBackupEvent() when restorePressed != null:
return restorePressed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedBackupEvent value)  started,required TResult Function( SignInSubmittedBackupEvent value)  signInSubmitted,required TResult Function( RegisterSubmittedBackupEvent value)  registerSubmitted,required TResult Function( SignOutPressedBackupEvent value)  signOutPressed,required TResult Function( UploadPressedBackupEvent value)  uploadPressed,required TResult Function( RestorePressedBackupEvent value)  restorePressed,}){
final _that = this;
switch (_that) {
case StartedBackupEvent():
return started(_that);case SignInSubmittedBackupEvent():
return signInSubmitted(_that);case RegisterSubmittedBackupEvent():
return registerSubmitted(_that);case SignOutPressedBackupEvent():
return signOutPressed(_that);case UploadPressedBackupEvent():
return uploadPressed(_that);case RestorePressedBackupEvent():
return restorePressed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedBackupEvent value)?  started,TResult? Function( SignInSubmittedBackupEvent value)?  signInSubmitted,TResult? Function( RegisterSubmittedBackupEvent value)?  registerSubmitted,TResult? Function( SignOutPressedBackupEvent value)?  signOutPressed,TResult? Function( UploadPressedBackupEvent value)?  uploadPressed,TResult? Function( RestorePressedBackupEvent value)?  restorePressed,}){
final _that = this;
switch (_that) {
case StartedBackupEvent() when started != null:
return started(_that);case SignInSubmittedBackupEvent() when signInSubmitted != null:
return signInSubmitted(_that);case RegisterSubmittedBackupEvent() when registerSubmitted != null:
return registerSubmitted(_that);case SignOutPressedBackupEvent() when signOutPressed != null:
return signOutPressed(_that);case UploadPressedBackupEvent() when uploadPressed != null:
return uploadPressed(_that);case RestorePressedBackupEvent() when restorePressed != null:
return restorePressed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String email,  String password)?  signInSubmitted,TResult Function( String email,  String password)?  registerSubmitted,TResult Function()?  signOutPressed,TResult Function()?  uploadPressed,TResult Function()?  restorePressed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedBackupEvent() when started != null:
return started();case SignInSubmittedBackupEvent() when signInSubmitted != null:
return signInSubmitted(_that.email,_that.password);case RegisterSubmittedBackupEvent() when registerSubmitted != null:
return registerSubmitted(_that.email,_that.password);case SignOutPressedBackupEvent() when signOutPressed != null:
return signOutPressed();case UploadPressedBackupEvent() when uploadPressed != null:
return uploadPressed();case RestorePressedBackupEvent() when restorePressed != null:
return restorePressed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String email,  String password)  signInSubmitted,required TResult Function( String email,  String password)  registerSubmitted,required TResult Function()  signOutPressed,required TResult Function()  uploadPressed,required TResult Function()  restorePressed,}) {final _that = this;
switch (_that) {
case StartedBackupEvent():
return started();case SignInSubmittedBackupEvent():
return signInSubmitted(_that.email,_that.password);case RegisterSubmittedBackupEvent():
return registerSubmitted(_that.email,_that.password);case SignOutPressedBackupEvent():
return signOutPressed();case UploadPressedBackupEvent():
return uploadPressed();case RestorePressedBackupEvent():
return restorePressed();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String email,  String password)?  signInSubmitted,TResult? Function( String email,  String password)?  registerSubmitted,TResult? Function()?  signOutPressed,TResult? Function()?  uploadPressed,TResult? Function()?  restorePressed,}) {final _that = this;
switch (_that) {
case StartedBackupEvent() when started != null:
return started();case SignInSubmittedBackupEvent() when signInSubmitted != null:
return signInSubmitted(_that.email,_that.password);case RegisterSubmittedBackupEvent() when registerSubmitted != null:
return registerSubmitted(_that.email,_that.password);case SignOutPressedBackupEvent() when signOutPressed != null:
return signOutPressed();case UploadPressedBackupEvent() when uploadPressed != null:
return uploadPressed();case RestorePressedBackupEvent() when restorePressed != null:
return restorePressed();case _:
  return null;

}
}

}

/// @nodoc


class StartedBackupEvent implements BackupEvent {
  const StartedBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.started()';
}


}




/// @nodoc


class SignInSubmittedBackupEvent implements BackupEvent {
  const SignInSubmittedBackupEvent(this.email, this.password);
  

 final  String email;
 final  String password;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInSubmittedBackupEventCopyWith<SignInSubmittedBackupEvent> get copyWith => _$SignInSubmittedBackupEventCopyWithImpl<SignInSubmittedBackupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInSubmittedBackupEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,password);
}

@override
String toString() {
    return 'BackupEvent.signInSubmitted(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $SignInSubmittedBackupEventCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $SignInSubmittedBackupEventCopyWith(SignInSubmittedBackupEvent value, $Res Function(SignInSubmittedBackupEvent) _then) = _$SignInSubmittedBackupEventCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class _$SignInSubmittedBackupEventCopyWithImpl<$Res>
    implements $SignInSubmittedBackupEventCopyWith<$Res> {
  _$SignInSubmittedBackupEventCopyWithImpl(this._self, this._then);

  final SignInSubmittedBackupEvent _self;
  final $Res Function(SignInSubmittedBackupEvent) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(SignInSubmittedBackupEvent(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RegisterSubmittedBackupEvent implements BackupEvent {
  const RegisterSubmittedBackupEvent(this.email, this.password);
  

 final  String email;
 final  String password;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterSubmittedBackupEventCopyWith<RegisterSubmittedBackupEvent> get copyWith => _$RegisterSubmittedBackupEventCopyWithImpl<RegisterSubmittedBackupEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterSubmittedBackupEvent&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,password);
}

@override
String toString() {
    return 'BackupEvent.registerSubmitted(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class $RegisterSubmittedBackupEventCopyWith<$Res> implements $BackupEventCopyWith<$Res> {
  factory $RegisterSubmittedBackupEventCopyWith(RegisterSubmittedBackupEvent value, $Res Function(RegisterSubmittedBackupEvent) _then) = _$RegisterSubmittedBackupEventCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class _$RegisterSubmittedBackupEventCopyWithImpl<$Res>
    implements $RegisterSubmittedBackupEventCopyWith<$Res> {
  _$RegisterSubmittedBackupEventCopyWithImpl(this._self, this._then);

  final RegisterSubmittedBackupEvent _self;
  final $Res Function(RegisterSubmittedBackupEvent) _then;

/// Create a copy of BackupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(RegisterSubmittedBackupEvent(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SignOutPressedBackupEvent implements BackupEvent {
  const SignOutPressedBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignOutPressedBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.signOutPressed()';
}


}




/// @nodoc


class UploadPressedBackupEvent implements BackupEvent {
  const UploadPressedBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadPressedBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.uploadPressed()';
}


}




/// @nodoc


class RestorePressedBackupEvent implements BackupEvent {
  const RestorePressedBackupEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RestorePressedBackupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupEvent.restorePressed()';
}


}




/// @nodoc
mixin _$BackupState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState()';
}


}

/// @nodoc
class $BackupStateCopyWith<$Res>  {
$BackupStateCopyWith(BackupState _, $Res Function(BackupState) __);
}


/// Adds pattern-matching-related methods to [BackupState].
extension BackupStatePatterns on BackupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupInitial value)?  initial,TResult Function( BackupLoading value)?  loading,TResult Function( BackupError value)?  error,TResult Function( BackupLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial(_that);case BackupLoading() when loading != null:
return loading(_that);case BackupError() when error != null:
return error(_that);case BackupLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupInitial value)  initial,required TResult Function( BackupLoading value)  loading,required TResult Function( BackupError value)  error,required TResult Function( BackupLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case BackupInitial():
return initial(_that);case BackupLoading():
return loading(_that);case BackupError():
return error(_that);case BackupLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupInitial value)?  initial,TResult? Function( BackupLoading value)?  loading,TResult? Function( BackupError value)?  error,TResult? Function( BackupLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial(_that);case BackupLoading() when loading != null:
return loading(_that);case BackupError() when error != null:
return error(_that);case BackupLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( bool available,  BackupUserEntity? user,  DateTime? lastBackupAt,  BackupBusy busy,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial();case BackupLoading() when loading != null:
return loading();case BackupError() when error != null:
return error(_that.failure);case BackupLoaded() when loaded != null:
return loaded(_that.available,_that.user,_that.lastBackupAt,_that.busy,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( bool available,  BackupUserEntity? user,  DateTime? lastBackupAt,  BackupBusy busy,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)  loaded,}) {final _that = this;
switch (_that) {
case BackupInitial():
return initial();case BackupLoading():
return loading();case BackupError():
return error(_that.failure);case BackupLoaded():
return loaded(_that.available,_that.user,_that.lastBackupAt,_that.busy,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( bool available,  BackupUserEntity? user,  DateTime? lastBackupAt,  BackupBusy busy,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? errorMessage)?  loaded,}) {final _that = this;
switch (_that) {
case BackupInitial() when initial != null:
return initial();case BackupLoading() when loading != null:
return loading();case BackupError() when error != null:
return error(_that.failure);case BackupLoaded() when loaded != null:
return loaded(_that.available,_that.user,_that.lastBackupAt,_that.busy,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class BackupInitial implements BackupState {
  const BackupInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState.initial()';
}


}




/// @nodoc


class BackupLoading implements BackupState {
  const BackupLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupState.loading()';
}


}




/// @nodoc


class BackupError implements BackupState {
  const BackupError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupErrorCopyWith<BackupError> get copyWith => _$BackupErrorCopyWithImpl<BackupError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'BackupState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $BackupErrorCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory $BackupErrorCopyWith(BackupError value, $Res Function(BackupError) _then) = _$BackupErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$BackupErrorCopyWithImpl<$Res>
    implements $BackupErrorCopyWith<$Res> {
  _$BackupErrorCopyWithImpl(this._self, this._then);

  final BackupError _self;
  final $Res Function(BackupError) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(BackupError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class BackupLoaded implements BackupState {
  const BackupLoaded({this.available = false, this.user, this.lastBackupAt, this.busy = BackupBusy.none, this.feedback, this.feedbackIsError = false, this.feedbackId = 0, this.errorMessage});
  

@JsonKey() final  bool available;
 final  BackupUserEntity? user;
 final  DateTime? lastBackupAt;
@JsonKey() final  BackupBusy busy;
 final  String? feedback;
@JsonKey() final  bool feedbackIsError;
@JsonKey() final  int feedbackId;
 final  String? errorMessage;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupLoadedCopyWith<BackupLoaded> get copyWith => _$BackupLoadedCopyWithImpl<BackupLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupLoaded&&(identical(other.available, available) || other.available == available)&&(identical(other.user, user) || other.user == user)&&(identical(other.lastBackupAt, lastBackupAt) || other.lastBackupAt == lastBackupAt)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackIsError, feedbackIsError) || other.feedbackIsError == feedbackIsError)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,available,user,lastBackupAt,busy,feedback,feedbackIsError,feedbackId,errorMessage);
}

@override
String toString() {
    return 'BackupState.loaded(available: $available, user: $user, lastBackupAt: $lastBackupAt, busy: $busy, feedback: $feedback, feedbackIsError: $feedbackIsError, feedbackId: $feedbackId, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $BackupLoadedCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory $BackupLoadedCopyWith(BackupLoaded value, $Res Function(BackupLoaded) _then) = _$BackupLoadedCopyWithImpl;
@useResult
$Res call({
 bool available, BackupUserEntity? user, DateTime? lastBackupAt, BackupBusy busy, String? feedback, bool feedbackIsError, int feedbackId, String? errorMessage
});




}
/// @nodoc
class _$BackupLoadedCopyWithImpl<$Res>
    implements $BackupLoadedCopyWith<$Res> {
  _$BackupLoadedCopyWithImpl(this._self, this._then);

  final BackupLoaded _self;
  final $Res Function(BackupLoaded) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? available = null,Object? user = freezed,Object? lastBackupAt = freezed,Object? busy = null,Object? feedback = freezed,Object? feedbackIsError = null,Object? feedbackId = null,Object? errorMessage = freezed,}) {
  return _then(BackupLoaded(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as BackupUserEntity?,lastBackupAt: freezed == lastBackupAt ? _self.lastBackupAt : lastBackupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as BackupBusy,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackIsError: null == feedbackIsError ? _self.feedbackIsError : feedbackIsError // ignore: cast_nullable_to_non_nullable
as bool,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
