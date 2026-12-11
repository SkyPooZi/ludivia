// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stats_bucket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatsBucketModel {

 DateTime get start; int get minutes;
/// Create a copy of StatsBucketModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsBucketModelCopyWith<StatsBucketModel> get copyWith => _$StatsBucketModelCopyWithImpl<StatsBucketModel>(this as StatsBucketModel, _$identity);

  /// Serializes this StatsBucketModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatsBucketModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsBucketModel&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatsBucketModel;
  return Object.hash(runtimeType,_this.start,_this.minutes);
}

@override
String toString() {
  final _this = this as StatsBucketModel;
  return 'StatsBucketModel(start: ${_this.start}, minutes: ${_this.minutes})';
}


}

/// @nodoc
abstract mixin class $StatsBucketModelCopyWith<$Res>  {
  factory $StatsBucketModelCopyWith(StatsBucketModel value, $Res Function(StatsBucketModel) _then) = _$StatsBucketModelCopyWithImpl;
@useResult
$Res call({
 DateTime start, int minutes
});




}
/// @nodoc
class _$StatsBucketModelCopyWithImpl<$Res>
    implements $StatsBucketModelCopyWith<$Res> {
  _$StatsBucketModelCopyWithImpl(this._self, this._then);

  final StatsBucketModel _self;
  final $Res Function(StatsBucketModel) _then;

/// Create a copy of StatsBucketModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? minutes = null,}) {
  return _then(StatsBucketModel(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StatsBucketModel].
extension StatsBucketModelPatterns on StatsBucketModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatsBucketModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatsBucketModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatsBucketModel value)  $default,){
final _that = this;
switch (_that) {
case _StatsBucketModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatsBucketModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatsBucketModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  int minutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatsBucketModel() when $default != null:
return $default(_that.start,_that.minutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  int minutes)  $default,) {final _that = this;
switch (_that) {
case _StatsBucketModel():
return $default(_that.start,_that.minutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  int minutes)?  $default,) {final _that = this;
switch (_that) {
case _StatsBucketModel() when $default != null:
return $default(_that.start,_that.minutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatsBucketModel extends StatsBucketModel {
  const _StatsBucketModel({required this.start, this.minutes = 0}): super._();
  factory _StatsBucketModel.fromJson(Map<String, dynamic> json) => _$StatsBucketModelFromJson(json);

@override final  DateTime start;
@override@JsonKey() final  int minutes;

/// Create a copy of StatsBucketModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatsBucketModelCopyWith<_StatsBucketModel> get copyWith => __$StatsBucketModelCopyWithImpl<_StatsBucketModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatsBucketModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatsBucketModel&&(identical(other.start, start) || other.start == start)&&(identical(other.minutes, minutes) || other.minutes == minutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,start,minutes);
}

@override
String toString() {
    return 'StatsBucketModel(start: $start, minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class _$StatsBucketModelCopyWith<$Res> implements $StatsBucketModelCopyWith<$Res> {
  factory _$StatsBucketModelCopyWith(_StatsBucketModel value, $Res Function(_StatsBucketModel) _then) = __$StatsBucketModelCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, int minutes
});




}
/// @nodoc
class __$StatsBucketModelCopyWithImpl<$Res>
    implements _$StatsBucketModelCopyWith<$Res> {
  __$StatsBucketModelCopyWithImpl(this._self, this._then);

  final _StatsBucketModel _self;
  final $Res Function(_StatsBucketModel) _then;

/// Create a copy of StatsBucketModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? minutes = null,}) {
  return _then(_StatsBucketModel(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
