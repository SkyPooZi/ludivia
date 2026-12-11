// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollectionSummaryModel {

@JsonKey(name: 'total_games') int get totalGames;@JsonKey(name: 'total_minutes') int get totalMinutes;@JsonKey(name: 'count_by_status') Map<String, int> get countByStatus;
/// Create a copy of CollectionSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionSummaryModelCopyWith<CollectionSummaryModel> get copyWith => _$CollectionSummaryModelCopyWithImpl<CollectionSummaryModel>(this as CollectionSummaryModel, _$identity);

  /// Serializes this CollectionSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CollectionSummaryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionSummaryModel&&(identical(other.totalGames, _this.totalGames) || other.totalGames == _this.totalGames)&&(identical(other.totalMinutes, _this.totalMinutes) || other.totalMinutes == _this.totalMinutes)&&const DeepCollectionEquality().equals(other.countByStatus, _this.countByStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CollectionSummaryModel;
  return Object.hash(runtimeType,_this.totalGames,_this.totalMinutes,const DeepCollectionEquality().hash(_this.countByStatus));
}

@override
String toString() {
  final _this = this as CollectionSummaryModel;
  return 'CollectionSummaryModel(totalGames: ${_this.totalGames}, totalMinutes: ${_this.totalMinutes}, countByStatus: ${_this.countByStatus})';
}


}

/// @nodoc
abstract mixin class $CollectionSummaryModelCopyWith<$Res>  {
  factory $CollectionSummaryModelCopyWith(CollectionSummaryModel value, $Res Function(CollectionSummaryModel) _then) = _$CollectionSummaryModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'count_by_status') Map<String, int> countByStatus
});




}
/// @nodoc
class _$CollectionSummaryModelCopyWithImpl<$Res>
    implements $CollectionSummaryModelCopyWith<$Res> {
  _$CollectionSummaryModelCopyWithImpl(this._self, this._then);

  final CollectionSummaryModel _self;
  final $Res Function(CollectionSummaryModel) _then;

/// Create a copy of CollectionSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalGames = null,Object? totalMinutes = null,Object? countByStatus = null,}) {
  return _then(CollectionSummaryModel(
totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,countByStatus: null == countByStatus ? _self.countByStatus : countByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionSummaryModel].
extension CollectionSummaryModelPatterns on CollectionSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _CollectionSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionSummaryModel() when $default != null:
return $default(_that.totalGames,_that.totalMinutes,_that.countByStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus)  $default,) {final _that = this;
switch (_that) {
case _CollectionSummaryModel():
return $default(_that.totalGames,_that.totalMinutes,_that.countByStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus)?  $default,) {final _that = this;
switch (_that) {
case _CollectionSummaryModel() when $default != null:
return $default(_that.totalGames,_that.totalMinutes,_that.countByStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionSummaryModel extends CollectionSummaryModel {
  const _CollectionSummaryModel({@JsonKey(name: 'total_games') this.totalGames = 0, @JsonKey(name: 'total_minutes') this.totalMinutes = 0, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus = const <String, int>{}}): _countByStatus = countByStatus,super._();
  factory _CollectionSummaryModel.fromJson(Map<String, dynamic> json) => _$CollectionSummaryModelFromJson(json);

@override@JsonKey(name: 'total_games') final  int totalGames;
@override@JsonKey(name: 'total_minutes') final  int totalMinutes;
 final  Map<String, int> _countByStatus;
@override@JsonKey(name: 'count_by_status') Map<String, int> get countByStatus {
  if (_countByStatus is EqualUnmodifiableMapView) return _countByStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countByStatus);
}


/// Create a copy of CollectionSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionSummaryModelCopyWith<_CollectionSummaryModel> get copyWith => __$CollectionSummaryModelCopyWithImpl<_CollectionSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionSummaryModel&&(identical(other.totalGames, totalGames) || other.totalGames == totalGames)&&(identical(other.totalMinutes, totalMinutes) || other.totalMinutes == totalMinutes)&&const DeepCollectionEquality().equals(other.countByStatus, _countByStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalGames,totalMinutes,const DeepCollectionEquality().hash(_countByStatus));
}

@override
String toString() {
    return 'CollectionSummaryModel(totalGames: $totalGames, totalMinutes: $totalMinutes, countByStatus: $countByStatus)';
}


}

/// @nodoc
abstract mixin class _$CollectionSummaryModelCopyWith<$Res> implements $CollectionSummaryModelCopyWith<$Res> {
  factory _$CollectionSummaryModelCopyWith(_CollectionSummaryModel value, $Res Function(_CollectionSummaryModel) _then) = __$CollectionSummaryModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'count_by_status') Map<String, int> countByStatus
});




}
/// @nodoc
class __$CollectionSummaryModelCopyWithImpl<$Res>
    implements _$CollectionSummaryModelCopyWith<$Res> {
  __$CollectionSummaryModelCopyWithImpl(this._self, this._then);

  final _CollectionSummaryModel _self;
  final $Res Function(_CollectionSummaryModel) _then;

/// Create a copy of CollectionSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalGames = null,Object? totalMinutes = null,Object? countByStatus = null,}) {
  return _then(_CollectionSummaryModel(
totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,countByStatus: null == countByStatus ? _self._countByStatus : countByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
