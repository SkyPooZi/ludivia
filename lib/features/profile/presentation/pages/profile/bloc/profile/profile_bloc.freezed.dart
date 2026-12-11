// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedProfileEvent value)?  started,TResult Function( RefreshedProfileEvent value)?  refreshed,TResult Function( NameChangedProfileEvent value)?  nameChanged,TResult Function( WeeklyTargetChangedProfileEvent value)?  weeklyTargetChanged,TResult Function( ReminderToggledProfileEvent value)?  reminderToggled,TResult Function( ExportRequestedProfileEvent value)?  exportRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedProfileEvent() when started != null:
return started(_that);case RefreshedProfileEvent() when refreshed != null:
return refreshed(_that);case NameChangedProfileEvent() when nameChanged != null:
return nameChanged(_that);case WeeklyTargetChangedProfileEvent() when weeklyTargetChanged != null:
return weeklyTargetChanged(_that);case ReminderToggledProfileEvent() when reminderToggled != null:
return reminderToggled(_that);case ExportRequestedProfileEvent() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedProfileEvent value)  started,required TResult Function( RefreshedProfileEvent value)  refreshed,required TResult Function( NameChangedProfileEvent value)  nameChanged,required TResult Function( WeeklyTargetChangedProfileEvent value)  weeklyTargetChanged,required TResult Function( ReminderToggledProfileEvent value)  reminderToggled,required TResult Function( ExportRequestedProfileEvent value)  exportRequested,}){
final _that = this;
switch (_that) {
case StartedProfileEvent():
return started(_that);case RefreshedProfileEvent():
return refreshed(_that);case NameChangedProfileEvent():
return nameChanged(_that);case WeeklyTargetChangedProfileEvent():
return weeklyTargetChanged(_that);case ReminderToggledProfileEvent():
return reminderToggled(_that);case ExportRequestedProfileEvent():
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedProfileEvent value)?  started,TResult? Function( RefreshedProfileEvent value)?  refreshed,TResult? Function( NameChangedProfileEvent value)?  nameChanged,TResult? Function( WeeklyTargetChangedProfileEvent value)?  weeklyTargetChanged,TResult? Function( ReminderToggledProfileEvent value)?  reminderToggled,TResult? Function( ExportRequestedProfileEvent value)?  exportRequested,}){
final _that = this;
switch (_that) {
case StartedProfileEvent() when started != null:
return started(_that);case RefreshedProfileEvent() when refreshed != null:
return refreshed(_that);case NameChangedProfileEvent() when nameChanged != null:
return nameChanged(_that);case WeeklyTargetChangedProfileEvent() when weeklyTargetChanged != null:
return weeklyTargetChanged(_that);case ReminderToggledProfileEvent() when reminderToggled != null:
return reminderToggled(_that);case ExportRequestedProfileEvent() when exportRequested != null:
return exportRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String name)?  nameChanged,TResult Function( int hours)?  weeklyTargetChanged,TResult Function( bool enabled)?  reminderToggled,TResult Function()?  exportRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedProfileEvent() when started != null:
return started();case RefreshedProfileEvent() when refreshed != null:
return refreshed();case NameChangedProfileEvent() when nameChanged != null:
return nameChanged(_that.name);case WeeklyTargetChangedProfileEvent() when weeklyTargetChanged != null:
return weeklyTargetChanged(_that.hours);case ReminderToggledProfileEvent() when reminderToggled != null:
return reminderToggled(_that.enabled);case ExportRequestedProfileEvent() when exportRequested != null:
return exportRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String name)  nameChanged,required TResult Function( int hours)  weeklyTargetChanged,required TResult Function( bool enabled)  reminderToggled,required TResult Function()  exportRequested,}) {final _that = this;
switch (_that) {
case StartedProfileEvent():
return started();case RefreshedProfileEvent():
return refreshed();case NameChangedProfileEvent():
return nameChanged(_that.name);case WeeklyTargetChangedProfileEvent():
return weeklyTargetChanged(_that.hours);case ReminderToggledProfileEvent():
return reminderToggled(_that.enabled);case ExportRequestedProfileEvent():
return exportRequested();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String name)?  nameChanged,TResult? Function( int hours)?  weeklyTargetChanged,TResult? Function( bool enabled)?  reminderToggled,TResult? Function()?  exportRequested,}) {final _that = this;
switch (_that) {
case StartedProfileEvent() when started != null:
return started();case RefreshedProfileEvent() when refreshed != null:
return refreshed();case NameChangedProfileEvent() when nameChanged != null:
return nameChanged(_that.name);case WeeklyTargetChangedProfileEvent() when weeklyTargetChanged != null:
return weeklyTargetChanged(_that.hours);case ReminderToggledProfileEvent() when reminderToggled != null:
return reminderToggled(_that.enabled);case ExportRequestedProfileEvent() when exportRequested != null:
return exportRequested();case _:
  return null;

}
}

}

/// @nodoc


class StartedProfileEvent implements ProfileEvent {
  const StartedProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.started()';
}


}




/// @nodoc


class RefreshedProfileEvent implements ProfileEvent {
  const RefreshedProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshedProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.refreshed()';
}


}




/// @nodoc


class NameChangedProfileEvent implements ProfileEvent {
  const NameChangedProfileEvent(this.name);
  

 final  String name;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NameChangedProfileEventCopyWith<NameChangedProfileEvent> get copyWith => _$NameChangedProfileEventCopyWithImpl<NameChangedProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NameChangedProfileEvent&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'ProfileEvent.nameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class $NameChangedProfileEventCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $NameChangedProfileEventCopyWith(NameChangedProfileEvent value, $Res Function(NameChangedProfileEvent) _then) = _$NameChangedProfileEventCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$NameChangedProfileEventCopyWithImpl<$Res>
    implements $NameChangedProfileEventCopyWith<$Res> {
  _$NameChangedProfileEventCopyWithImpl(this._self, this._then);

  final NameChangedProfileEvent _self;
  final $Res Function(NameChangedProfileEvent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(NameChangedProfileEvent(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WeeklyTargetChangedProfileEvent implements ProfileEvent {
  const WeeklyTargetChangedProfileEvent(this.hours);
  

 final  int hours;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyTargetChangedProfileEventCopyWith<WeeklyTargetChangedProfileEvent> get copyWith => _$WeeklyTargetChangedProfileEventCopyWithImpl<WeeklyTargetChangedProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyTargetChangedProfileEvent&&(identical(other.hours, hours) || other.hours == hours));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hours);
}

@override
String toString() {
    return 'ProfileEvent.weeklyTargetChanged(hours: $hours)';
}


}

/// @nodoc
abstract mixin class $WeeklyTargetChangedProfileEventCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $WeeklyTargetChangedProfileEventCopyWith(WeeklyTargetChangedProfileEvent value, $Res Function(WeeklyTargetChangedProfileEvent) _then) = _$WeeklyTargetChangedProfileEventCopyWithImpl;
@useResult
$Res call({
 int hours
});




}
/// @nodoc
class _$WeeklyTargetChangedProfileEventCopyWithImpl<$Res>
    implements $WeeklyTargetChangedProfileEventCopyWith<$Res> {
  _$WeeklyTargetChangedProfileEventCopyWithImpl(this._self, this._then);

  final WeeklyTargetChangedProfileEvent _self;
  final $Res Function(WeeklyTargetChangedProfileEvent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hours = null,}) {
  return _then(WeeklyTargetChangedProfileEvent(
null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ReminderToggledProfileEvent implements ProfileEvent {
  const ReminderToggledProfileEvent(this.enabled);
  

 final  bool enabled;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderToggledProfileEventCopyWith<ReminderToggledProfileEvent> get copyWith => _$ReminderToggledProfileEventCopyWithImpl<ReminderToggledProfileEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderToggledProfileEvent&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'ProfileEvent.reminderToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ReminderToggledProfileEventCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $ReminderToggledProfileEventCopyWith(ReminderToggledProfileEvent value, $Res Function(ReminderToggledProfileEvent) _then) = _$ReminderToggledProfileEventCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ReminderToggledProfileEventCopyWithImpl<$Res>
    implements $ReminderToggledProfileEventCopyWith<$Res> {
  _$ReminderToggledProfileEventCopyWithImpl(this._self, this._then);

  final ReminderToggledProfileEvent _self;
  final $Res Function(ReminderToggledProfileEvent) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ReminderToggledProfileEvent(
null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ExportRequestedProfileEvent implements ProfileEvent {
  const ExportRequestedProfileEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportRequestedProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.exportRequested()';
}


}




/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProfileInitial value)?  initial,TResult Function( ProfileLoading value)?  loading,TResult Function( ProfileError value)?  error,TResult Function( ProfileLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProfileInitial() when initial != null:
return initial(_that);case ProfileLoading() when loading != null:
return loading(_that);case ProfileError() when error != null:
return error(_that);case ProfileLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProfileInitial value)  initial,required TResult Function( ProfileLoading value)  loading,required TResult Function( ProfileError value)  error,required TResult Function( ProfileLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case ProfileInitial():
return initial(_that);case ProfileLoading():
return loading(_that);case ProfileError():
return error(_that);case ProfileLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProfileInitial value)?  initial,TResult? Function( ProfileLoading value)?  loading,TResult? Function( ProfileError value)?  error,TResult? Function( ProfileLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case ProfileInitial() when initial != null:
return initial(_that);case ProfileLoading() when loading != null:
return loading(_that);case ProfileError() when error != null:
return error(_that);case ProfileLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( NetworkException failure)?  error,TResult Function( ProfileEntity profile,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? exportPath,  int exportToken,  bool exporting)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProfileInitial() when initial != null:
return initial();case ProfileLoading() when loading != null:
return loading();case ProfileError() when error != null:
return error(_that.failure);case ProfileLoaded() when loaded != null:
return loaded(_that.profile,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.exportPath,_that.exportToken,_that.exporting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( NetworkException failure)  error,required TResult Function( ProfileEntity profile,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? exportPath,  int exportToken,  bool exporting)  loaded,}) {final _that = this;
switch (_that) {
case ProfileInitial():
return initial();case ProfileLoading():
return loading();case ProfileError():
return error(_that.failure);case ProfileLoaded():
return loaded(_that.profile,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.exportPath,_that.exportToken,_that.exporting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( NetworkException failure)?  error,TResult? Function( ProfileEntity profile,  String? feedback,  bool feedbackIsError,  int feedbackId,  String? exportPath,  int exportToken,  bool exporting)?  loaded,}) {final _that = this;
switch (_that) {
case ProfileInitial() when initial != null:
return initial();case ProfileLoading() when loading != null:
return loading();case ProfileError() when error != null:
return error(_that.failure);case ProfileLoaded() when loaded != null:
return loaded(_that.profile,_that.feedback,_that.feedbackIsError,_that.feedbackId,_that.exportPath,_that.exportToken,_that.exporting);case _:
  return null;

}
}

}

/// @nodoc


class ProfileInitial implements ProfileState {
  const ProfileInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.initial()';
}


}




/// @nodoc


class ProfileLoading implements ProfileState {
  const ProfileLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileState.loading()';
}


}




/// @nodoc


class ProfileError implements ProfileState {
  const ProfileError({required this.failure});
  

 final  NetworkException failure;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileErrorCopyWith<ProfileError> get copyWith => _$ProfileErrorCopyWithImpl<ProfileError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ProfileState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ProfileErrorCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory $ProfileErrorCopyWith(ProfileError value, $Res Function(ProfileError) _then) = _$ProfileErrorCopyWithImpl;
@useResult
$Res call({
 NetworkException failure
});




}
/// @nodoc
class _$ProfileErrorCopyWithImpl<$Res>
    implements $ProfileErrorCopyWith<$Res> {
  _$ProfileErrorCopyWithImpl(this._self, this._then);

  final ProfileError _self;
  final $Res Function(ProfileError) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ProfileError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,
  ));
}


}

/// @nodoc


class ProfileLoaded implements ProfileState {
  const ProfileLoaded({required this.profile, this.feedback, this.feedbackIsError = false, this.feedbackId = 0, this.exportPath, this.exportToken = 0, this.exporting = false});
  

 final  ProfileEntity profile;
 final  String? feedback;
@JsonKey() final  bool feedbackIsError;
@JsonKey() final  int feedbackId;
 final  String? exportPath;
@JsonKey() final  int exportToken;
@JsonKey() final  bool exporting;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileLoadedCopyWith<ProfileLoaded> get copyWith => _$ProfileLoadedCopyWithImpl<ProfileLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileLoaded&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackIsError, feedbackIsError) || other.feedbackIsError == feedbackIsError)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId)&&(identical(other.exportPath, exportPath) || other.exportPath == exportPath)&&(identical(other.exportToken, exportToken) || other.exportToken == exportToken)&&(identical(other.exporting, exporting) || other.exporting == exporting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile,feedback,feedbackIsError,feedbackId,exportPath,exportToken,exporting);
}

@override
String toString() {
    return 'ProfileState.loaded(profile: $profile, feedback: $feedback, feedbackIsError: $feedbackIsError, feedbackId: $feedbackId, exportPath: $exportPath, exportToken: $exportToken, exporting: $exporting)';
}


}

/// @nodoc
abstract mixin class $ProfileLoadedCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory $ProfileLoadedCopyWith(ProfileLoaded value, $Res Function(ProfileLoaded) _then) = _$ProfileLoadedCopyWithImpl;
@useResult
$Res call({
 ProfileEntity profile, String? feedback, bool feedbackIsError, int feedbackId, String? exportPath, int exportToken, bool exporting
});




}
/// @nodoc
class _$ProfileLoadedCopyWithImpl<$Res>
    implements $ProfileLoadedCopyWith<$Res> {
  _$ProfileLoadedCopyWithImpl(this._self, this._then);

  final ProfileLoaded _self;
  final $Res Function(ProfileLoaded) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,Object? feedback = freezed,Object? feedbackIsError = null,Object? feedbackId = null,Object? exportPath = freezed,Object? exportToken = null,Object? exporting = null,}) {
  return _then(ProfileLoaded(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as ProfileEntity,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackIsError: null == feedbackIsError ? _self.feedbackIsError : feedbackIsError // ignore: cast_nullable_to_non_nullable
as bool,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,exportPath: freezed == exportPath ? _self.exportPath : exportPath // ignore: cast_nullable_to_non_nullable
as String?,exportToken: null == exportToken ? _self.exportToken : exportToken // ignore: cast_nullable_to_non_nullable
as int,exporting: null == exporting ? _self.exporting : exporting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
