// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupUserModel {

 String get uid; String get email;
/// Create a copy of BackupUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupUserModelCopyWith<BackupUserModel> get copyWith => _$BackupUserModelCopyWithImpl<BackupUserModel>(this as BackupUserModel, _$identity);

  /// Serializes this BackupUserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackupUserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupUserModel&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackupUserModel;
  return Object.hash(runtimeType,_this.uid,_this.email);
}

@override
String toString() {
  final _this = this as BackupUserModel;
  return 'BackupUserModel(uid: ${_this.uid}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $BackupUserModelCopyWith<$Res>  {
  factory $BackupUserModelCopyWith(BackupUserModel value, $Res Function(BackupUserModel) _then) = _$BackupUserModelCopyWithImpl;
@useResult
$Res call({
 String uid, String email
});




}
/// @nodoc
class _$BackupUserModelCopyWithImpl<$Res>
    implements $BackupUserModelCopyWith<$Res> {
  _$BackupUserModelCopyWithImpl(this._self, this._then);

  final BackupUserModel _self;
  final $Res Function(BackupUserModel) _then;

/// Create a copy of BackupUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? email = null,}) {
  return _then(BackupUserModel(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupUserModel].
extension BackupUserModelPatterns on BackupUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupUserModel value)  $default,){
final _that = this;
switch (_that) {
case _BackupUserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _BackupUserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupUserModel() when $default != null:
return $default(_that.uid,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String email)  $default,) {final _that = this;
switch (_that) {
case _BackupUserModel():
return $default(_that.uid,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String email)?  $default,) {final _that = this;
switch (_that) {
case _BackupUserModel() when $default != null:
return $default(_that.uid,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupUserModel extends BackupUserModel {
  const _BackupUserModel({required this.uid, this.email = ''}): super._();
  factory _BackupUserModel.fromJson(Map<String, dynamic> json) => _$BackupUserModelFromJson(json);

@override final  String uid;
@override@JsonKey() final  String email;

/// Create a copy of BackupUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupUserModelCopyWith<_BackupUserModel> get copyWith => __$BackupUserModelCopyWithImpl<_BackupUserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupUserModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupUserModel&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uid,email);
}

@override
String toString() {
    return 'BackupUserModel(uid: $uid, email: $email)';
}


}

/// @nodoc
abstract mixin class _$BackupUserModelCopyWith<$Res> implements $BackupUserModelCopyWith<$Res> {
  factory _$BackupUserModelCopyWith(_BackupUserModel value, $Res Function(_BackupUserModel) _then) = __$BackupUserModelCopyWithImpl;
@override @useResult
$Res call({
 String uid, String email
});




}
/// @nodoc
class __$BackupUserModelCopyWithImpl<$Res>
    implements _$BackupUserModelCopyWith<$Res> {
  __$BackupUserModelCopyWithImpl(this._self, this._then);

  final _BackupUserModel _self;
  final $Res Function(_BackupUserModel) _then;

/// Create a copy of BackupUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? email = null,}) {
  return _then(_BackupUserModel(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
