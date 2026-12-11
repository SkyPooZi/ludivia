// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatisticsModel {

 StatsRange get range;@JsonKey(name: 'total_minutes') int get totalMinutes;@JsonKey(name: 'previous_minutes') int get previousMinutes; List<StatsBucketModel> get buckets;@JsonKey(name: 'all_time_minutes') int get allTimeMinutes;@JsonKey(name: 'count_by_status') Map<String, int> get countByStatus;@JsonKey(name: 'total_games') int get totalGames;@JsonKey(name: 'top_games') List<TopGameModel> get topGames;@JsonKey(name: 'unplayed_on_sale') int get unplayedOnSale;
/// Create a copy of StatisticsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticsModelCopyWith<StatisticsModel> get copyWith => _$StatisticsModelCopyWithImpl<StatisticsModel>(this as StatisticsModel, _$identity);

  /// Serializes this StatisticsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatisticsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticsModel&&(identical(other.range, _this.range) || other.range == _this.range)&&(identical(other.totalMinutes, _this.totalMinutes) || other.totalMinutes == _this.totalMinutes)&&(identical(other.previousMinutes, _this.previousMinutes) || other.previousMinutes == _this.previousMinutes)&&const DeepCollectionEquality().equals(other.buckets, _this.buckets)&&(identical(other.allTimeMinutes, _this.allTimeMinutes) || other.allTimeMinutes == _this.allTimeMinutes)&&const DeepCollectionEquality().equals(other.countByStatus, _this.countByStatus)&&(identical(other.totalGames, _this.totalGames) || other.totalGames == _this.totalGames)&&const DeepCollectionEquality().equals(other.topGames, _this.topGames)&&(identical(other.unplayedOnSale, _this.unplayedOnSale) || other.unplayedOnSale == _this.unplayedOnSale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatisticsModel;
  return Object.hash(runtimeType,_this.range,_this.totalMinutes,_this.previousMinutes,const DeepCollectionEquality().hash(_this.buckets),_this.allTimeMinutes,const DeepCollectionEquality().hash(_this.countByStatus),_this.totalGames,const DeepCollectionEquality().hash(_this.topGames),_this.unplayedOnSale);
}

@override
String toString() {
  final _this = this as StatisticsModel;
  return 'StatisticsModel(range: ${_this.range}, totalMinutes: ${_this.totalMinutes}, previousMinutes: ${_this.previousMinutes}, buckets: ${_this.buckets}, allTimeMinutes: ${_this.allTimeMinutes}, countByStatus: ${_this.countByStatus}, totalGames: ${_this.totalGames}, topGames: ${_this.topGames}, unplayedOnSale: ${_this.unplayedOnSale})';
}


}

/// @nodoc
abstract mixin class $StatisticsModelCopyWith<$Res>  {
  factory $StatisticsModelCopyWith(StatisticsModel value, $Res Function(StatisticsModel) _then) = _$StatisticsModelCopyWithImpl;
@useResult
$Res call({
 StatsRange range,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'previous_minutes') int previousMinutes, List<StatsBucketModel> buckets,@JsonKey(name: 'all_time_minutes') int allTimeMinutes,@JsonKey(name: 'count_by_status') Map<String, int> countByStatus,@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'top_games') List<TopGameModel> topGames,@JsonKey(name: 'unplayed_on_sale') int unplayedOnSale
});




}
/// @nodoc
class _$StatisticsModelCopyWithImpl<$Res>
    implements $StatisticsModelCopyWith<$Res> {
  _$StatisticsModelCopyWithImpl(this._self, this._then);

  final StatisticsModel _self;
  final $Res Function(StatisticsModel) _then;

/// Create a copy of StatisticsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? range = null,Object? totalMinutes = null,Object? previousMinutes = null,Object? buckets = null,Object? allTimeMinutes = null,Object? countByStatus = null,Object? totalGames = null,Object? topGames = null,Object? unplayedOnSale = null,}) {
  return _then(StatisticsModel(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,previousMinutes: null == previousMinutes ? _self.previousMinutes : previousMinutes // ignore: cast_nullable_to_non_nullable
as int,buckets: null == buckets ? _self.buckets : buckets // ignore: cast_nullable_to_non_nullable
as List<StatsBucketModel>,allTimeMinutes: null == allTimeMinutes ? _self.allTimeMinutes : allTimeMinutes // ignore: cast_nullable_to_non_nullable
as int,countByStatus: null == countByStatus ? _self.countByStatus : countByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,topGames: null == topGames ? _self.topGames : topGames // ignore: cast_nullable_to_non_nullable
as List<TopGameModel>,unplayedOnSale: null == unplayedOnSale ? _self.unplayedOnSale : unplayedOnSale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticsModel].
extension StatisticsModelPatterns on StatisticsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticsModel value)  $default,){
final _that = this;
switch (_that) {
case _StatisticsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticsModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatsRange range, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'previous_minutes')  int previousMinutes,  List<StatsBucketModel> buckets, @JsonKey(name: 'all_time_minutes')  int allTimeMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'top_games')  List<TopGameModel> topGames, @JsonKey(name: 'unplayed_on_sale')  int unplayedOnSale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticsModel() when $default != null:
return $default(_that.range,_that.totalMinutes,_that.previousMinutes,_that.buckets,_that.allTimeMinutes,_that.countByStatus,_that.totalGames,_that.topGames,_that.unplayedOnSale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatsRange range, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'previous_minutes')  int previousMinutes,  List<StatsBucketModel> buckets, @JsonKey(name: 'all_time_minutes')  int allTimeMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'top_games')  List<TopGameModel> topGames, @JsonKey(name: 'unplayed_on_sale')  int unplayedOnSale)  $default,) {final _that = this;
switch (_that) {
case _StatisticsModel():
return $default(_that.range,_that.totalMinutes,_that.previousMinutes,_that.buckets,_that.allTimeMinutes,_that.countByStatus,_that.totalGames,_that.topGames,_that.unplayedOnSale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatsRange range, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'previous_minutes')  int previousMinutes,  List<StatsBucketModel> buckets, @JsonKey(name: 'all_time_minutes')  int allTimeMinutes, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'top_games')  List<TopGameModel> topGames, @JsonKey(name: 'unplayed_on_sale')  int unplayedOnSale)?  $default,) {final _that = this;
switch (_that) {
case _StatisticsModel() when $default != null:
return $default(_that.range,_that.totalMinutes,_that.previousMinutes,_that.buckets,_that.allTimeMinutes,_that.countByStatus,_that.totalGames,_that.topGames,_that.unplayedOnSale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatisticsModel extends StatisticsModel {
  const _StatisticsModel({required this.range, @JsonKey(name: 'total_minutes') this.totalMinutes = 0, @JsonKey(name: 'previous_minutes') this.previousMinutes = 0,  List<StatsBucketModel> buckets = const <StatsBucketModel>[], @JsonKey(name: 'all_time_minutes') this.allTimeMinutes = 0, @JsonKey(name: 'count_by_status')  Map<String, int> countByStatus = const <String, int>{}, @JsonKey(name: 'total_games') this.totalGames = 0, @JsonKey(name: 'top_games')  List<TopGameModel> topGames = const <TopGameModel>[], @JsonKey(name: 'unplayed_on_sale') this.unplayedOnSale = 0}): _buckets = buckets,_countByStatus = countByStatus,_topGames = topGames,super._();
  factory _StatisticsModel.fromJson(Map<String, dynamic> json) => _$StatisticsModelFromJson(json);

@override final  StatsRange range;
@override@JsonKey(name: 'total_minutes') final  int totalMinutes;
@override@JsonKey(name: 'previous_minutes') final  int previousMinutes;
 final  List<StatsBucketModel> _buckets;
@override@JsonKey() List<StatsBucketModel> get buckets {
  if (_buckets is EqualUnmodifiableListView) return _buckets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_buckets);
}

@override@JsonKey(name: 'all_time_minutes') final  int allTimeMinutes;
 final  Map<String, int> _countByStatus;
@override@JsonKey(name: 'count_by_status') Map<String, int> get countByStatus {
  if (_countByStatus is EqualUnmodifiableMapView) return _countByStatus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countByStatus);
}

@override@JsonKey(name: 'total_games') final  int totalGames;
 final  List<TopGameModel> _topGames;
@override@JsonKey(name: 'top_games') List<TopGameModel> get topGames {
  if (_topGames is EqualUnmodifiableListView) return _topGames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topGames);
}

@override@JsonKey(name: 'unplayed_on_sale') final  int unplayedOnSale;

/// Create a copy of StatisticsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticsModelCopyWith<_StatisticsModel> get copyWith => __$StatisticsModelCopyWithImpl<_StatisticsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatisticsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticsModel&&(identical(other.range, range) || other.range == range)&&(identical(other.totalMinutes, totalMinutes) || other.totalMinutes == totalMinutes)&&(identical(other.previousMinutes, previousMinutes) || other.previousMinutes == previousMinutes)&&const DeepCollectionEquality().equals(other.buckets, _buckets)&&(identical(other.allTimeMinutes, allTimeMinutes) || other.allTimeMinutes == allTimeMinutes)&&const DeepCollectionEquality().equals(other.countByStatus, _countByStatus)&&(identical(other.totalGames, totalGames) || other.totalGames == totalGames)&&const DeepCollectionEquality().equals(other.topGames, _topGames)&&(identical(other.unplayedOnSale, unplayedOnSale) || other.unplayedOnSale == unplayedOnSale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,range,totalMinutes,previousMinutes,const DeepCollectionEquality().hash(_buckets),allTimeMinutes,const DeepCollectionEquality().hash(_countByStatus),totalGames,const DeepCollectionEquality().hash(_topGames),unplayedOnSale);
}

@override
String toString() {
    return 'StatisticsModel(range: $range, totalMinutes: $totalMinutes, previousMinutes: $previousMinutes, buckets: $buckets, allTimeMinutes: $allTimeMinutes, countByStatus: $countByStatus, totalGames: $totalGames, topGames: $topGames, unplayedOnSale: $unplayedOnSale)';
}


}

/// @nodoc
abstract mixin class _$StatisticsModelCopyWith<$Res> implements $StatisticsModelCopyWith<$Res> {
  factory _$StatisticsModelCopyWith(_StatisticsModel value, $Res Function(_StatisticsModel) _then) = __$StatisticsModelCopyWithImpl;
@override @useResult
$Res call({
 StatsRange range,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'previous_minutes') int previousMinutes, List<StatsBucketModel> buckets,@JsonKey(name: 'all_time_minutes') int allTimeMinutes,@JsonKey(name: 'count_by_status') Map<String, int> countByStatus,@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'top_games') List<TopGameModel> topGames,@JsonKey(name: 'unplayed_on_sale') int unplayedOnSale
});




}
/// @nodoc
class __$StatisticsModelCopyWithImpl<$Res>
    implements _$StatisticsModelCopyWith<$Res> {
  __$StatisticsModelCopyWithImpl(this._self, this._then);

  final _StatisticsModel _self;
  final $Res Function(_StatisticsModel) _then;

/// Create a copy of StatisticsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? range = null,Object? totalMinutes = null,Object? previousMinutes = null,Object? buckets = null,Object? allTimeMinutes = null,Object? countByStatus = null,Object? totalGames = null,Object? topGames = null,Object? unplayedOnSale = null,}) {
  return _then(_StatisticsModel(
range: null == range ? _self.range : range // ignore: cast_nullable_to_non_nullable
as StatsRange,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,previousMinutes: null == previousMinutes ? _self.previousMinutes : previousMinutes // ignore: cast_nullable_to_non_nullable
as int,buckets: null == buckets ? _self._buckets : buckets // ignore: cast_nullable_to_non_nullable
as List<StatsBucketModel>,allTimeMinutes: null == allTimeMinutes ? _self.allTimeMinutes : allTimeMinutes // ignore: cast_nullable_to_non_nullable
as int,countByStatus: null == countByStatus ? _self._countByStatus : countByStatus // ignore: cast_nullable_to_non_nullable
as Map<String, int>,totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,topGames: null == topGames ? _self._topGames : topGames // ignore: cast_nullable_to_non_nullable
as List<TopGameModel>,unplayedOnSale: null == unplayedOnSale ? _self.unplayedOnSale : unplayedOnSale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
