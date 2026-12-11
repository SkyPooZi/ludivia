// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StatisticsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatisticsEvent()';
}


}

/// @nodoc
class $StatisticsEventCopyWith<$Res>  {
$StatisticsEventCopyWith(StatisticsEvent _, $Res Function(StatisticsEvent) __);
}


/// Adds pattern-matching-related methods to [StatisticsEvent].
extension StatisticsEventPatterns on StatisticsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedStatisticsEvent value)?  started,TResult Function( RefreshedStatisticsEvent value)?  refreshed,TResult Function( RangeChangedStatisticsEvent value)?  rangeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedStatisticsEvent() when started != null:
return started(_that);case RefreshedStatisticsEvent() when refreshed != null:
return refreshed(_that);case RangeChangedStatisticsEvent() when rangeChanged != null:
return rangeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedStatisticsEvent value)  started,required TResult Function( RefreshedStatisticsEvent value)  refreshed,required TResult Function( RangeChangedStatisticsEvent value)  rangeChanged,}){
final _that = this;
switch (_that) {
case StartedStatisticsEvent():
return started(_that);case RefreshedStatisticsEvent():
return refreshed(_that);case RangeChangedStatisticsEvent():
return rangeChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedStatisticsEvent value)?  started,TResult? Function( RefreshedStatisticsEvent value)?  refreshed,TResult? Function( RangeChangedStatisticsEvent value)?  rangeChanged,}){
final _that = this;
switch (_that) {
case StartedStatisticsEvent() when started != null:
return started(_that);case RefreshedStatisticsEvent() when refreshed != null:
return refreshed(_that);case RangeChangedStatisticsEvent() when rangeChanged != null:
return rangeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( StatsRange range)?  rangeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedStatisticsEvent() when started != null:
return started();case RefreshedStatisticsEvent() when refreshed != null:
return refreshed();case RangeChangedStatisticsEvent() when rangeChanged != null:
return rangeChanged(_that.range);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( StatsRange range)  rangeChanged,}) {final _that = this;
switch (_that) {
case StartedStatisticsEvent():
return started();case RefreshedStatisticsEvent():
return refreshed();case RangeChangedStatisticsEvent():
return rangeChanged(_that.range);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( StatsRange range)?  rangeChanged,}) {final _that = this;
switch (_that) {
case StartedStatisticsEvent() when started != null:
return started();case RefreshedStatisticsEvent() when refreshed != null:
return refreshed();case RangeChangedStatisticsEvent() when rangeChanged != null:
return rangeChanged(_that.range);case _:
  return null;

}
}

}

/// @nodoc


class StartedStatisticsEvent implements StatisticsEvent {
  const StartedStatisticsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedStatisticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatisticsEvent.started()';
}


}




/// @nodoc


class RefreshedStatisticsEvent implements StatisticsEvent {
  const RefreshedStatisticsEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshedStatisticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StatisticsEvent.refreshed()';
}


}




/// @nodoc


class RangeChangedStatisticsEvent implements StatisticsEvent {
  const RangeChangedStatisticsEvent(this.range);
  

 final  StatsRange range;

/// Create a copy of StatisticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RangeChangedStatisticsEventCopyWith<RangeChangedStatisticsEvent> get copyWith => _$RangeChangedStatisticsEventCopyWithImpl<RangeChangedStatisticsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RangeChangedStatisticsEvent&&(identical(other.range, range) || other.range == range));
}


@override
int get hashCode {
    return Object.hash(runtimeType,range);
}

@override
String toString() {
    return 'StatisticsEvent.rangeChanged(range: $range)';
}


}

/// @nodoc
abstract mixin class $RangeChangedStatisticsEventCopyWith<$Res> implements $StatisticsEventCopyWith<$Res> {
  factory $RangeChangedStatisticsEventCopyWith(RangeChangedStatisticsEvent value, $Res Function(RangeChangedStatisticsEvent) _then) = _$RangeChangedStatisticsEventCopyWithImpl;
@useResult
$Res call({
 StatsRange range
});




}
/// @nodoc
class _$RangeChangedStatisticsEventCopyWithImpl<$Res>
    implements $RangeChangedStatisticsEventCopyWith<$Res> {
  _$RangeChangedStatisticsEventCopyWithImpl(this._self, this._then);

  final RangeChangedStatisticsEvent _self;
  final $Res Function(RangeChangedStatisticsEvent) _then;

/// Create a copy of StatisticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? range = null,}) {
  return _then(RangeChangedStatisticsEvent(
null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}


}

/// @nodoc
mixin _$StatisticsState {

 StatsRange get range;
/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsStateCopyWith<StatisticsState> get copyWith => _$StatisticsStateCopyWithImpl<StatisticsState>(this as StatisticsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StatisticsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsState&&(identical(other.range, _this.range) || other.range == _this.range));
}


@override
int get hashCode {
  final _this = this as StatisticsState;
  return Object.hash(runtimeType,_this.range);
}

@override
String toString() {
  final _this = this as StatisticsState;
  return 'StatisticsState(range: ${_this.range})';
}


}

/// @nodoc
abstract mixin class $StatisticsStateCopyWith<$Res>  {
  factory $StatisticsStateCopyWith(StatisticsState value, $Res Function(StatisticsState) _then) = _$StatisticsStateCopyWithImpl;
@useResult
$Res call({
 StatsRange range
});




}
/// @nodoc
class _$StatisticsStateCopyWithImpl<$Res>
    implements $StatisticsStateCopyWith<$Res> {
  _$StatisticsStateCopyWithImpl(this._self, this._then);

  final StatisticsState _self;
  final $Res Function(StatisticsState) _then;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = null,}) {
  return _then(_self.copyWith(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsState].
extension StatisticsStatePatterns on StatisticsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StatisticsInitial value)?  initial,TResult Function( StatisticsLoading value)?  loading,TResult Function( StatisticsError value)?  error,TResult Function( StatisticsLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StatisticsInitial() when initial != null:
return initial(_that);case StatisticsLoading() when loading != null:
return loading(_that);case StatisticsError() when error != null:
return error(_that);case StatisticsLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StatisticsInitial value)  initial,required TResult Function( StatisticsLoading value)  loading,required TResult Function( StatisticsError value)  error,required TResult Function( StatisticsLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case StatisticsInitial():
return initial(_that);case StatisticsLoading():
return loading(_that);case StatisticsError():
return error(_that);case StatisticsLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StatisticsInitial value)?  initial,TResult? Function( StatisticsLoading value)?  loading,TResult? Function( StatisticsError value)?  error,TResult? Function( StatisticsLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case StatisticsInitial() when initial != null:
return initial(_that);case StatisticsLoading() when loading != null:
return loading(_that);case StatisticsError() when error != null:
return error(_that);case StatisticsLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StatsRange range)?  initial,TResult Function( StatsRange range)?  loading,TResult Function( NetworkException failure,  StatsRange range)?  error,TResult Function( StatisticsEntity stats,  StatsRange range)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StatisticsInitial() when initial != null:
return initial(_that.range);case StatisticsLoading() when loading != null:
return loading(_that.range);case StatisticsError() when error != null:
return error(_that.failure,_that.range);case StatisticsLoaded() when loaded != null:
return loaded(_that.stats,_that.range);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StatsRange range)  initial,required TResult Function( StatsRange range)  loading,required TResult Function( NetworkException failure,  StatsRange range)  error,required TResult Function( StatisticsEntity stats,  StatsRange range)  loaded,}) {final _that = this;
switch (_that) {
case StatisticsInitial():
return initial(_that.range);case StatisticsLoading():
return loading(_that.range);case StatisticsError():
return error(_that.failure,_that.range);case StatisticsLoaded():
return loaded(_that.stats,_that.range);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StatsRange range)?  initial,TResult? Function( StatsRange range)?  loading,TResult? Function( NetworkException failure,  StatsRange range)?  error,TResult? Function( StatisticsEntity stats,  StatsRange range)?  loaded,}) {final _that = this;
switch (_that) {
case StatisticsInitial() when initial != null:
return initial(_that.range);case StatisticsLoading() when loading != null:
return loading(_that.range);case StatisticsError() when error != null:
return error(_that.failure,_that.range);case StatisticsLoaded() when loaded != null:
return loaded(_that.stats,_that.range);case _:
  return null;

}
}

}

/// @nodoc


class StatisticsInitial implements StatisticsState {
  const StatisticsInitial({this.range = StatsRange.week});
  

@override@JsonKey() final  StatsRange range;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsInitialCopyWith<StatisticsInitial> get copyWith => _$StatisticsInitialCopyWithImpl<StatisticsInitial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsInitial&&(identical(other.range, range) || other.range == range));
}


@override
int get hashCode {
    return Object.hash(runtimeType,range);
}

@override
String toString() {
    return 'StatisticsState.initial(range: $range)';
}


}

/// @nodoc
abstract mixin class $StatisticsInitialCopyWith<$Res> implements $StatisticsStateCopyWith<$Res> {
  factory $StatisticsInitialCopyWith(StatisticsInitial value, $Res Function(StatisticsInitial) _then) = _$StatisticsInitialCopyWithImpl;
@override @useResult
$Res call({
 StatsRange range
});




}
/// @nodoc
class _$StatisticsInitialCopyWithImpl<$Res>
    implements $StatisticsInitialCopyWith<$Res> {
  _$StatisticsInitialCopyWithImpl(this._self, this._then);

  final StatisticsInitial _self;
  final $Res Function(StatisticsInitial) _then;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,}) {
  return _then(StatisticsInitial(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}


}

/// @nodoc


class StatisticsLoading implements StatisticsState {
  const StatisticsLoading({this.range = StatsRange.week});
  

@override@JsonKey() final  StatsRange range;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsLoadingCopyWith<StatisticsLoading> get copyWith => _$StatisticsLoadingCopyWithImpl<StatisticsLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsLoading&&(identical(other.range, range) || other.range == range));
}


@override
int get hashCode {
    return Object.hash(runtimeType,range);
}

@override
String toString() {
    return 'StatisticsState.loading(range: $range)';
}


}

/// @nodoc
abstract mixin class $StatisticsLoadingCopyWith<$Res> implements $StatisticsStateCopyWith<$Res> {
  factory $StatisticsLoadingCopyWith(StatisticsLoading value, $Res Function(StatisticsLoading) _then) = _$StatisticsLoadingCopyWithImpl;
@override @useResult
$Res call({
 StatsRange range
});




}
/// @nodoc
class _$StatisticsLoadingCopyWithImpl<$Res>
    implements $StatisticsLoadingCopyWith<$Res> {
  _$StatisticsLoadingCopyWithImpl(this._self, this._then);

  final StatisticsLoading _self;
  final $Res Function(StatisticsLoading) _then;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,}) {
  return _then(StatisticsLoading(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}


}

/// @nodoc


class StatisticsError implements StatisticsState {
  const StatisticsError({required this.failure, this.range = StatsRange.week});
  

 final  NetworkException failure;
@override@JsonKey() final  StatsRange range;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsErrorCopyWith<StatisticsError> get copyWith => _$StatisticsErrorCopyWithImpl<StatisticsError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.range, range) || other.range == range));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,range);
}

@override
String toString() {
    return 'StatisticsState.error(failure: $failure, range: $range)';
}


}

/// @nodoc
abstract mixin class $StatisticsErrorCopyWith<$Res> implements $StatisticsStateCopyWith<$Res> {
  factory $StatisticsErrorCopyWith(StatisticsError value, $Res Function(StatisticsError) _then) = _$StatisticsErrorCopyWithImpl;
@override @useResult
$Res call({
 NetworkException failure, StatsRange range
});




}
/// @nodoc
class _$StatisticsErrorCopyWithImpl<$Res>
    implements $StatisticsErrorCopyWith<$Res> {
  _$StatisticsErrorCopyWithImpl(this._self, this._then);

  final StatisticsError _self;
  final $Res Function(StatisticsError) _then;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? range = null,}) {
  return _then(StatisticsError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}


}

/// @nodoc


class StatisticsLoaded implements StatisticsState {
  const StatisticsLoaded({required this.stats, this.range = StatsRange.week});
  

 final  StatisticsEntity stats;
@override@JsonKey() final  StatsRange range;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsLoadedCopyWith<StatisticsLoaded> get copyWith => _$StatisticsLoadedCopyWithImpl<StatisticsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsLoaded&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.range, range) || other.range == range));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stats,range);
}

@override
String toString() {
    return 'StatisticsState.loaded(stats: $stats, range: $range)';
}


}

/// @nodoc
abstract mixin class $StatisticsLoadedCopyWith<$Res> implements $StatisticsStateCopyWith<$Res> {
  factory $StatisticsLoadedCopyWith(StatisticsLoaded value, $Res Function(StatisticsLoaded) _then) = _$StatisticsLoadedCopyWithImpl;
@override @useResult
$Res call({
 StatisticsEntity stats, StatsRange range
});




}
/// @nodoc
class _$StatisticsLoadedCopyWithImpl<$Res>
    implements $StatisticsLoadedCopyWith<$Res> {
  _$StatisticsLoadedCopyWithImpl(this._self, this._then);

  final StatisticsLoaded _self;
  final $Res Function(StatisticsLoaded) _then;

/// Create a copy of StatisticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stats = null,Object? range = null,}) {
  return _then(StatisticsLoaded(
stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as StatisticsEntity,range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,
  ));
}


}

// dart format on
