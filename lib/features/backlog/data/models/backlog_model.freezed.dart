// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backlog_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BacklogModel {

@JsonKey(name: 'total_count') int get totalCount; GameModel? get pick; List<GameModel> get oldest;
/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BacklogModelCopyWith<BacklogModel> get copyWith => _$BacklogModelCopyWithImpl<BacklogModel>(this as BacklogModel, _$identity);

  /// Serializes this BacklogModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BacklogModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BacklogModel&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.pick, _this.pick) || other.pick == _this.pick)&&const DeepCollectionEquality().equals(other.oldest, _this.oldest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BacklogModel;
  return Object.hash(runtimeType,_this.totalCount,_this.pick,const DeepCollectionEquality().hash(_this.oldest));
}

@override
String toString() {
  final _this = this as BacklogModel;
  return 'BacklogModel(totalCount: ${_this.totalCount}, pick: ${_this.pick}, oldest: ${_this.oldest})';
}


}

/// @nodoc
abstract mixin class $BacklogModelCopyWith<$Res>  {
  factory $BacklogModelCopyWith(BacklogModel value, $Res Function(BacklogModel) _then) = _$BacklogModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount, GameModel? pick, List<GameModel> oldest
});


$GameModelCopyWith<$Res>? get pick;

}
/// @nodoc
class _$BacklogModelCopyWithImpl<$Res>
    implements $BacklogModelCopyWith<$Res> {
  _$BacklogModelCopyWithImpl(this._self, this._then);

  final BacklogModel _self;
  final $Res Function(BacklogModel) _then;

/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCount = null,Object? pick = freezed,Object? oldest = null,}) {
  return _then(BacklogModel(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,pick: freezed == pick ? _self.pick : pick // ignore: cast_nullable_to_non_nullable
as GameModel?,oldest: null == oldest ? _self.oldest : oldest // ignore: cast_nullable_to_non_nullable
as List<GameModel>,
  ));
}
/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameModelCopyWith<$Res>? get pick {
    if (_self.pick == null) {
    return null;
  }

  return $GameModelCopyWith<$Res>(_self.pick!, (value) {
    return _then(_self.copyWith(pick: value));
  });
}
}


/// Adds pattern-matching-related methods to [BacklogModel].
extension BacklogModelPatterns on BacklogModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BacklogModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BacklogModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BacklogModel value)  $default,){
final _that = this;
switch (_that) {
case _BacklogModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BacklogModel value)?  $default,){
final _that = this;
switch (_that) {
case _BacklogModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount,  GameModel? pick,  List<GameModel> oldest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BacklogModel() when $default != null:
return $default(_that.totalCount,_that.pick,_that.oldest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_count')  int totalCount,  GameModel? pick,  List<GameModel> oldest)  $default,) {final _that = this;
switch (_that) {
case _BacklogModel():
return $default(_that.totalCount,_that.pick,_that.oldest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_count')  int totalCount,  GameModel? pick,  List<GameModel> oldest)?  $default,) {final _that = this;
switch (_that) {
case _BacklogModel() when $default != null:
return $default(_that.totalCount,_that.pick,_that.oldest);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BacklogModel extends BacklogModel {
  const _BacklogModel({@JsonKey(name: 'total_count') this.totalCount = 0, this.pick,  List<GameModel> oldest = const <GameModel>[]}): _oldest = oldest,super._();
  factory _BacklogModel.fromJson(Map<String, dynamic> json) => _$BacklogModelFromJson(json);

@override@JsonKey(name: 'total_count') final  int totalCount;
@override final  GameModel? pick;
 final  List<GameModel> _oldest;
@override@JsonKey() List<GameModel> get oldest {
  if (_oldest is EqualUnmodifiableListView) return _oldest;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_oldest);
}


/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BacklogModelCopyWith<_BacklogModel> get copyWith => __$BacklogModelCopyWithImpl<_BacklogModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BacklogModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BacklogModel&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.pick, pick) || other.pick == pick)&&const DeepCollectionEquality().equals(other.oldest, _oldest));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalCount,pick,const DeepCollectionEquality().hash(_oldest));
}

@override
String toString() {
    return 'BacklogModel(totalCount: $totalCount, pick: $pick, oldest: $oldest)';
}


}

/// @nodoc
abstract mixin class _$BacklogModelCopyWith<$Res> implements $BacklogModelCopyWith<$Res> {
  factory _$BacklogModelCopyWith(_BacklogModel value, $Res Function(_BacklogModel) _then) = __$BacklogModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_count') int totalCount, GameModel? pick, List<GameModel> oldest
});


@override $GameModelCopyWith<$Res>? get pick;

}
/// @nodoc
class __$BacklogModelCopyWithImpl<$Res>
    implements _$BacklogModelCopyWith<$Res> {
  __$BacklogModelCopyWithImpl(this._self, this._then);

  final _BacklogModel _self;
  final $Res Function(_BacklogModel) _then;

/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCount = null,Object? pick = freezed,Object? oldest = null,}) {
  return _then(_BacklogModel(
totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,pick: freezed == pick ? _self.pick : pick // ignore: cast_nullable_to_non_nullable
as GameModel?,oldest: null == oldest ? _self._oldest : oldest // ignore: cast_nullable_to_non_nullable
as List<GameModel>,
  ));
}

/// Create a copy of BacklogModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GameModelCopyWith<$Res>? get pick {
    if (_self.pick == null) {
    return null;
  }

  return $GameModelCopyWith<$Res>(_self.pick!, (value) {
    return _then(_self.copyWith(pick: value));
  });
}
}

// dart format on
