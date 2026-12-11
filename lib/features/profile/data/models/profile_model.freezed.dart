// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileModel {

@JsonKey(name: 'display_name') String get displayName;@JsonKey(name: 'shelf_since') DateTime? get shelfSince;@JsonKey(name: 'total_minutes') int get totalMinutes;@JsonKey(name: 'finished_count') int get finishedCount;@JsonKey(name: 'total_games') int get totalGames;@JsonKey(name: 'weekly_minutes') int get weeklyMinutes;@JsonKey(name: 'weekly_target_hours') int get weeklyTargetHours;@JsonKey(name: 'reminder_enabled') bool get reminderEnabled;@JsonKey(name: 'last_backup_at') DateTime? get lastBackupAt;@JsonKey(name: 'steam_linked') bool get steamLinked;
/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<ProfileModel> get copyWith => _$ProfileModelCopyWithImpl<ProfileModel>(this as ProfileModel, _$identity);

  /// Serializes this ProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProfileModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileModel&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.shelfSince, _this.shelfSince) || other.shelfSince == _this.shelfSince)&&(identical(other.totalMinutes, _this.totalMinutes) || other.totalMinutes == _this.totalMinutes)&&(identical(other.finishedCount, _this.finishedCount) || other.finishedCount == _this.finishedCount)&&(identical(other.totalGames, _this.totalGames) || other.totalGames == _this.totalGames)&&(identical(other.weeklyMinutes, _this.weeklyMinutes) || other.weeklyMinutes == _this.weeklyMinutes)&&(identical(other.weeklyTargetHours, _this.weeklyTargetHours) || other.weeklyTargetHours == _this.weeklyTargetHours)&&(identical(other.reminderEnabled, _this.reminderEnabled) || other.reminderEnabled == _this.reminderEnabled)&&(identical(other.lastBackupAt, _this.lastBackupAt) || other.lastBackupAt == _this.lastBackupAt)&&(identical(other.steamLinked, _this.steamLinked) || other.steamLinked == _this.steamLinked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProfileModel;
  return Object.hash(runtimeType,_this.displayName,_this.shelfSince,_this.totalMinutes,_this.finishedCount,_this.totalGames,_this.weeklyMinutes,_this.weeklyTargetHours,_this.reminderEnabled,_this.lastBackupAt,_this.steamLinked);
}

@override
String toString() {
  final _this = this as ProfileModel;
  return 'ProfileModel(displayName: ${_this.displayName}, shelfSince: ${_this.shelfSince}, totalMinutes: ${_this.totalMinutes}, finishedCount: ${_this.finishedCount}, totalGames: ${_this.totalGames}, weeklyMinutes: ${_this.weeklyMinutes}, weeklyTargetHours: ${_this.weeklyTargetHours}, reminderEnabled: ${_this.reminderEnabled}, lastBackupAt: ${_this.lastBackupAt}, steamLinked: ${_this.steamLinked})';
}


}

/// @nodoc
abstract mixin class $ProfileModelCopyWith<$Res>  {
  factory $ProfileModelCopyWith(ProfileModel value, $Res Function(ProfileModel) _then) = _$ProfileModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'display_name') String displayName,@JsonKey(name: 'shelf_since') DateTime? shelfSince,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'finished_count') int finishedCount,@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'weekly_minutes') int weeklyMinutes,@JsonKey(name: 'weekly_target_hours') int weeklyTargetHours,@JsonKey(name: 'reminder_enabled') bool reminderEnabled,@JsonKey(name: 'last_backup_at') DateTime? lastBackupAt,@JsonKey(name: 'steam_linked') bool steamLinked
});




}
/// @nodoc
class _$ProfileModelCopyWithImpl<$Res>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._self, this._then);

  final ProfileModel _self;
  final $Res Function(ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? displayName = null,Object? shelfSince = freezed,Object? totalMinutes = null,Object? finishedCount = null,Object? totalGames = null,Object? weeklyMinutes = null,Object? weeklyTargetHours = null,Object? reminderEnabled = null,Object? lastBackupAt = freezed,Object? steamLinked = null,}) {
  return _then(ProfileModel(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,shelfSince: freezed == shelfSince ? _self.shelfSince : shelfSince // ignore: cast_nullable_to_non_nullable
as DateTime?,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,finishedCount: null == finishedCount ? _self.finishedCount : finishedCount // ignore: cast_nullable_to_non_nullable
as int,totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,weeklyMinutes: null == weeklyMinutes ? _self.weeklyMinutes : weeklyMinutes // ignore: cast_nullable_to_non_nullable
as int,weeklyTargetHours: null == weeklyTargetHours ? _self.weeklyTargetHours : weeklyTargetHours // ignore: cast_nullable_to_non_nullable
as int,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastBackupAt: freezed == lastBackupAt ? _self.lastBackupAt : lastBackupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,steamLinked: null == steamLinked ? _self.steamLinked : steamLinked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileModel].
extension ProfileModelPatterns on ProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'shelf_since')  DateTime? shelfSince, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'finished_count')  int finishedCount, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'weekly_minutes')  int weeklyMinutes, @JsonKey(name: 'weekly_target_hours')  int weeklyTargetHours, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'last_backup_at')  DateTime? lastBackupAt, @JsonKey(name: 'steam_linked')  bool steamLinked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.displayName,_that.shelfSince,_that.totalMinutes,_that.finishedCount,_that.totalGames,_that.weeklyMinutes,_that.weeklyTargetHours,_that.reminderEnabled,_that.lastBackupAt,_that.steamLinked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'shelf_since')  DateTime? shelfSince, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'finished_count')  int finishedCount, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'weekly_minutes')  int weeklyMinutes, @JsonKey(name: 'weekly_target_hours')  int weeklyTargetHours, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'last_backup_at')  DateTime? lastBackupAt, @JsonKey(name: 'steam_linked')  bool steamLinked)  $default,) {final _that = this;
switch (_that) {
case _ProfileModel():
return $default(_that.displayName,_that.shelfSince,_that.totalMinutes,_that.finishedCount,_that.totalGames,_that.weeklyMinutes,_that.weeklyTargetHours,_that.reminderEnabled,_that.lastBackupAt,_that.steamLinked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'display_name')  String displayName, @JsonKey(name: 'shelf_since')  DateTime? shelfSince, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'finished_count')  int finishedCount, @JsonKey(name: 'total_games')  int totalGames, @JsonKey(name: 'weekly_minutes')  int weeklyMinutes, @JsonKey(name: 'weekly_target_hours')  int weeklyTargetHours, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'last_backup_at')  DateTime? lastBackupAt, @JsonKey(name: 'steam_linked')  bool steamLinked)?  $default,) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.displayName,_that.shelfSince,_that.totalMinutes,_that.finishedCount,_that.totalGames,_that.weeklyMinutes,_that.weeklyTargetHours,_that.reminderEnabled,_that.lastBackupAt,_that.steamLinked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileModel extends ProfileModel {
  const _ProfileModel({@JsonKey(name: 'display_name') this.displayName = 'Pemain', @JsonKey(name: 'shelf_since') this.shelfSince, @JsonKey(name: 'total_minutes') this.totalMinutes = 0, @JsonKey(name: 'finished_count') this.finishedCount = 0, @JsonKey(name: 'total_games') this.totalGames = 0, @JsonKey(name: 'weekly_minutes') this.weeklyMinutes = 0, @JsonKey(name: 'weekly_target_hours') this.weeklyTargetHours = 10, @JsonKey(name: 'reminder_enabled') this.reminderEnabled = false, @JsonKey(name: 'last_backup_at') this.lastBackupAt, @JsonKey(name: 'steam_linked') this.steamLinked = false}): super._();
  factory _ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

@override@JsonKey(name: 'display_name') final  String displayName;
@override@JsonKey(name: 'shelf_since') final  DateTime? shelfSince;
@override@JsonKey(name: 'total_minutes') final  int totalMinutes;
@override@JsonKey(name: 'finished_count') final  int finishedCount;
@override@JsonKey(name: 'total_games') final  int totalGames;
@override@JsonKey(name: 'weekly_minutes') final  int weeklyMinutes;
@override@JsonKey(name: 'weekly_target_hours') final  int weeklyTargetHours;
@override@JsonKey(name: 'reminder_enabled') final  bool reminderEnabled;
@override@JsonKey(name: 'last_backup_at') final  DateTime? lastBackupAt;
@override@JsonKey(name: 'steam_linked') final  bool steamLinked;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileModelCopyWith<_ProfileModel> get copyWith => __$ProfileModelCopyWithImpl<_ProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileModel&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.shelfSince, shelfSince) || other.shelfSince == shelfSince)&&(identical(other.totalMinutes, totalMinutes) || other.totalMinutes == totalMinutes)&&(identical(other.finishedCount, finishedCount) || other.finishedCount == finishedCount)&&(identical(other.totalGames, totalGames) || other.totalGames == totalGames)&&(identical(other.weeklyMinutes, weeklyMinutes) || other.weeklyMinutes == weeklyMinutes)&&(identical(other.weeklyTargetHours, weeklyTargetHours) || other.weeklyTargetHours == weeklyTargetHours)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&(identical(other.lastBackupAt, lastBackupAt) || other.lastBackupAt == lastBackupAt)&&(identical(other.steamLinked, steamLinked) || other.steamLinked == steamLinked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,displayName,shelfSince,totalMinutes,finishedCount,totalGames,weeklyMinutes,weeklyTargetHours,reminderEnabled,lastBackupAt,steamLinked);
}

@override
String toString() {
    return 'ProfileModel(displayName: $displayName, shelfSince: $shelfSince, totalMinutes: $totalMinutes, finishedCount: $finishedCount, totalGames: $totalGames, weeklyMinutes: $weeklyMinutes, weeklyTargetHours: $weeklyTargetHours, reminderEnabled: $reminderEnabled, lastBackupAt: $lastBackupAt, steamLinked: $steamLinked)';
}


}

/// @nodoc
abstract mixin class _$ProfileModelCopyWith<$Res> implements $ProfileModelCopyWith<$Res> {
  factory _$ProfileModelCopyWith(_ProfileModel value, $Res Function(_ProfileModel) _then) = __$ProfileModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'display_name') String displayName,@JsonKey(name: 'shelf_since') DateTime? shelfSince,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'finished_count') int finishedCount,@JsonKey(name: 'total_games') int totalGames,@JsonKey(name: 'weekly_minutes') int weeklyMinutes,@JsonKey(name: 'weekly_target_hours') int weeklyTargetHours,@JsonKey(name: 'reminder_enabled') bool reminderEnabled,@JsonKey(name: 'last_backup_at') DateTime? lastBackupAt,@JsonKey(name: 'steam_linked') bool steamLinked
});




}
/// @nodoc
class __$ProfileModelCopyWithImpl<$Res>
    implements _$ProfileModelCopyWith<$Res> {
  __$ProfileModelCopyWithImpl(this._self, this._then);

  final _ProfileModel _self;
  final $Res Function(_ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? displayName = null,Object? shelfSince = freezed,Object? totalMinutes = null,Object? finishedCount = null,Object? totalGames = null,Object? weeklyMinutes = null,Object? weeklyTargetHours = null,Object? reminderEnabled = null,Object? lastBackupAt = freezed,Object? steamLinked = null,}) {
  return _then(_ProfileModel(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,shelfSince: freezed == shelfSince ? _self.shelfSince : shelfSince // ignore: cast_nullable_to_non_nullable
as DateTime?,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,finishedCount: null == finishedCount ? _self.finishedCount : finishedCount // ignore: cast_nullable_to_non_nullable
as int,totalGames: null == totalGames ? _self.totalGames : totalGames // ignore: cast_nullable_to_non_nullable
as int,weeklyMinutes: null == weeklyMinutes ? _self.weeklyMinutes : weeklyMinutes // ignore: cast_nullable_to_non_nullable
as int,weeklyTargetHours: null == weeklyTargetHours ? _self.weeklyTargetHours : weeklyTargetHours // ignore: cast_nullable_to_non_nullable
as int,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastBackupAt: freezed == lastBackupAt ? _self.lastBackupAt : lastBackupAt // ignore: cast_nullable_to_non_nullable
as DateTime?,steamLinked: null == steamLinked ? _self.steamLinked : steamLinked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
