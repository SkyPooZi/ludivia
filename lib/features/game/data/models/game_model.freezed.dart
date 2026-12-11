// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameModel {

 int? get id; String get title; String get platform; String? get genre;@GameStatusConverter() GameStatus get status; int get progress;@JsonKey(name: 'progress_note') String? get progressNote; int? get rating; String? get review; String? get note;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'purchase_date') DateTime? get purchaseDate; int? get price;@JsonKey(name: 'bought_on_sale')@BoolIntConverter() bool get boughtOnSale;@JsonKey(name: 'cover_path') String? get coverPath;@JsonKey(name: 'cover_url') String? get coverUrl;@JsonKey(name: 'current_chapter') int? get currentChapter;@JsonKey(name: 'total_chapters') int? get totalChapters;@JsonKey(name: 'steam_app_id') int? get steamAppId;@JsonKey(name: 'total_minutes') int get totalMinutes;@JsonKey(name: 'last_played') DateTime? get lastPlayed;
/// Create a copy of GameModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameModelCopyWith<GameModel> get copyWith => _$GameModelCopyWithImpl<GameModel>(this as GameModel, _$identity);

  /// Serializes this GameModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.genre, _this.genre) || other.genre == _this.genre)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.progressNote, _this.progressNote) || other.progressNote == _this.progressNote)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.review, _this.review) || other.review == _this.review)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.purchaseDate, _this.purchaseDate) || other.purchaseDate == _this.purchaseDate)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.boughtOnSale, _this.boughtOnSale) || other.boughtOnSale == _this.boughtOnSale)&&(identical(other.coverPath, _this.coverPath) || other.coverPath == _this.coverPath)&&(identical(other.coverUrl, _this.coverUrl) || other.coverUrl == _this.coverUrl)&&(identical(other.currentChapter, _this.currentChapter) || other.currentChapter == _this.currentChapter)&&(identical(other.totalChapters, _this.totalChapters) || other.totalChapters == _this.totalChapters)&&(identical(other.steamAppId, _this.steamAppId) || other.steamAppId == _this.steamAppId)&&(identical(other.totalMinutes, _this.totalMinutes) || other.totalMinutes == _this.totalMinutes)&&(identical(other.lastPlayed, _this.lastPlayed) || other.lastPlayed == _this.lastPlayed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameModel;
  return Object.hashAll([runtimeType,_this.id,_this.title,_this.platform,_this.genre,_this.status,_this.progress,_this.progressNote,_this.rating,_this.review,_this.note,_this.createdAt,_this.purchaseDate,_this.price,_this.boughtOnSale,_this.coverPath,_this.coverUrl,_this.currentChapter,_this.totalChapters,_this.steamAppId,_this.totalMinutes,_this.lastPlayed]);
}

@override
String toString() {
  final _this = this as GameModel;
  return 'GameModel(id: ${_this.id}, title: ${_this.title}, platform: ${_this.platform}, genre: ${_this.genre}, status: ${_this.status}, progress: ${_this.progress}, progressNote: ${_this.progressNote}, rating: ${_this.rating}, review: ${_this.review}, note: ${_this.note}, createdAt: ${_this.createdAt}, purchaseDate: ${_this.purchaseDate}, price: ${_this.price}, boughtOnSale: ${_this.boughtOnSale}, coverPath: ${_this.coverPath}, coverUrl: ${_this.coverUrl}, currentChapter: ${_this.currentChapter}, totalChapters: ${_this.totalChapters}, steamAppId: ${_this.steamAppId}, totalMinutes: ${_this.totalMinutes}, lastPlayed: ${_this.lastPlayed})';
}


}

/// @nodoc
abstract mixin class $GameModelCopyWith<$Res>  {
  factory $GameModelCopyWith(GameModel value, $Res Function(GameModel) _then) = _$GameModelCopyWithImpl;
@useResult
$Res call({
 int? id, String title, String platform, String? genre,@GameStatusConverter() GameStatus status, int progress,@JsonKey(name: 'progress_note') String? progressNote, int? rating, String? review, String? note,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'purchase_date') DateTime? purchaseDate, int? price,@JsonKey(name: 'bought_on_sale')@BoolIntConverter() bool boughtOnSale,@JsonKey(name: 'cover_path') String? coverPath,@JsonKey(name: 'cover_url') String? coverUrl,@JsonKey(name: 'current_chapter') int? currentChapter,@JsonKey(name: 'total_chapters') int? totalChapters,@JsonKey(name: 'steam_app_id') int? steamAppId,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'last_played') DateTime? lastPlayed
});




}
/// @nodoc
class _$GameModelCopyWithImpl<$Res>
    implements $GameModelCopyWith<$Res> {
  _$GameModelCopyWithImpl(this._self, this._then);

  final GameModel _self;
  final $Res Function(GameModel) _then;

/// Create a copy of GameModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = null,Object? platform = null,Object? genre = freezed,Object? status = null,Object? progress = null,Object? progressNote = freezed,Object? rating = freezed,Object? review = freezed,Object? note = freezed,Object? createdAt = null,Object? purchaseDate = freezed,Object? price = freezed,Object? boughtOnSale = null,Object? coverPath = freezed,Object? coverUrl = freezed,Object? currentChapter = freezed,Object? totalChapters = freezed,Object? steamAppId = freezed,Object? totalMinutes = null,Object? lastPlayed = freezed,}) {
  return _then(GameModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,genre: freezed == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,progressNote: freezed == progressNote ? _self.progressNote : progressNote // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,boughtOnSale: null == boughtOnSale ? _self.boughtOnSale : boughtOnSale // ignore: cast_nullable_to_non_nullable
as bool,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,currentChapter: freezed == currentChapter ? _self.currentChapter : currentChapter // ignore: cast_nullable_to_non_nullable
as int?,totalChapters: freezed == totalChapters ? _self.totalChapters : totalChapters // ignore: cast_nullable_to_non_nullable
as int?,steamAppId: freezed == steamAppId ? _self.steamAppId : steamAppId // ignore: cast_nullable_to_non_nullable
as int?,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,lastPlayed: freezed == lastPlayed ? _self.lastPlayed : lastPlayed // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [GameModel].
extension GameModelPatterns on GameModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameModel value)  $default,){
final _that = this;
switch (_that) {
case _GameModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameModel value)?  $default,){
final _that = this;
switch (_that) {
case _GameModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String title,  String platform,  String? genre, @GameStatusConverter()  GameStatus status,  int progress, @JsonKey(name: 'progress_note')  String? progressNote,  int? rating,  String? review,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'purchase_date')  DateTime? purchaseDate,  int? price, @JsonKey(name: 'bought_on_sale')@BoolIntConverter()  bool boughtOnSale, @JsonKey(name: 'cover_path')  String? coverPath, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'current_chapter')  int? currentChapter, @JsonKey(name: 'total_chapters')  int? totalChapters, @JsonKey(name: 'steam_app_id')  int? steamAppId, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'last_played')  DateTime? lastPlayed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameModel() when $default != null:
return $default(_that.id,_that.title,_that.platform,_that.genre,_that.status,_that.progress,_that.progressNote,_that.rating,_that.review,_that.note,_that.createdAt,_that.purchaseDate,_that.price,_that.boughtOnSale,_that.coverPath,_that.coverUrl,_that.currentChapter,_that.totalChapters,_that.steamAppId,_that.totalMinutes,_that.lastPlayed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String title,  String platform,  String? genre, @GameStatusConverter()  GameStatus status,  int progress, @JsonKey(name: 'progress_note')  String? progressNote,  int? rating,  String? review,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'purchase_date')  DateTime? purchaseDate,  int? price, @JsonKey(name: 'bought_on_sale')@BoolIntConverter()  bool boughtOnSale, @JsonKey(name: 'cover_path')  String? coverPath, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'current_chapter')  int? currentChapter, @JsonKey(name: 'total_chapters')  int? totalChapters, @JsonKey(name: 'steam_app_id')  int? steamAppId, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'last_played')  DateTime? lastPlayed)  $default,) {final _that = this;
switch (_that) {
case _GameModel():
return $default(_that.id,_that.title,_that.platform,_that.genre,_that.status,_that.progress,_that.progressNote,_that.rating,_that.review,_that.note,_that.createdAt,_that.purchaseDate,_that.price,_that.boughtOnSale,_that.coverPath,_that.coverUrl,_that.currentChapter,_that.totalChapters,_that.steamAppId,_that.totalMinutes,_that.lastPlayed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String title,  String platform,  String? genre, @GameStatusConverter()  GameStatus status,  int progress, @JsonKey(name: 'progress_note')  String? progressNote,  int? rating,  String? review,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'purchase_date')  DateTime? purchaseDate,  int? price, @JsonKey(name: 'bought_on_sale')@BoolIntConverter()  bool boughtOnSale, @JsonKey(name: 'cover_path')  String? coverPath, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'current_chapter')  int? currentChapter, @JsonKey(name: 'total_chapters')  int? totalChapters, @JsonKey(name: 'steam_app_id')  int? steamAppId, @JsonKey(name: 'total_minutes')  int totalMinutes, @JsonKey(name: 'last_played')  DateTime? lastPlayed)?  $default,) {final _that = this;
switch (_that) {
case _GameModel() when $default != null:
return $default(_that.id,_that.title,_that.platform,_that.genre,_that.status,_that.progress,_that.progressNote,_that.rating,_that.review,_that.note,_that.createdAt,_that.purchaseDate,_that.price,_that.boughtOnSale,_that.coverPath,_that.coverUrl,_that.currentChapter,_that.totalChapters,_that.steamAppId,_that.totalMinutes,_that.lastPlayed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameModel extends GameModel {
  const _GameModel({this.id, required this.title, required this.platform, this.genre, @GameStatusConverter() this.status = GameStatus.belumMain, this.progress = 0, @JsonKey(name: 'progress_note') this.progressNote, this.rating, this.review, this.note, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'purchase_date') this.purchaseDate, this.price, @JsonKey(name: 'bought_on_sale')@BoolIntConverter() this.boughtOnSale = false, @JsonKey(name: 'cover_path') this.coverPath, @JsonKey(name: 'cover_url') this.coverUrl, @JsonKey(name: 'current_chapter') this.currentChapter, @JsonKey(name: 'total_chapters') this.totalChapters, @JsonKey(name: 'steam_app_id') this.steamAppId, @JsonKey(name: 'total_minutes') this.totalMinutes = 0, @JsonKey(name: 'last_played') this.lastPlayed}): super._();
  factory _GameModel.fromJson(Map<String, dynamic> json) => _$GameModelFromJson(json);

@override final  int? id;
@override final  String title;
@override final  String platform;
@override final  String? genre;
@override@JsonKey()@GameStatusConverter() final  GameStatus status;
@override@JsonKey() final  int progress;
@override@JsonKey(name: 'progress_note') final  String? progressNote;
@override final  int? rating;
@override final  String? review;
@override final  String? note;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'purchase_date') final  DateTime? purchaseDate;
@override final  int? price;
@override@JsonKey(name: 'bought_on_sale')@BoolIntConverter() final  bool boughtOnSale;
@override@JsonKey(name: 'cover_path') final  String? coverPath;
@override@JsonKey(name: 'cover_url') final  String? coverUrl;
@override@JsonKey(name: 'current_chapter') final  int? currentChapter;
@override@JsonKey(name: 'total_chapters') final  int? totalChapters;
@override@JsonKey(name: 'steam_app_id') final  int? steamAppId;
@override@JsonKey(name: 'total_minutes') final  int totalMinutes;
@override@JsonKey(name: 'last_played') final  DateTime? lastPlayed;

/// Create a copy of GameModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameModelCopyWith<_GameModel> get copyWith => __$GameModelCopyWithImpl<_GameModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.genre, genre) || other.genre == genre)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.progressNote, progressNote) || other.progressNote == progressNote)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.review, review) || other.review == review)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.purchaseDate, purchaseDate) || other.purchaseDate == purchaseDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.boughtOnSale, boughtOnSale) || other.boughtOnSale == boughtOnSale)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.currentChapter, currentChapter) || other.currentChapter == currentChapter)&&(identical(other.totalChapters, totalChapters) || other.totalChapters == totalChapters)&&(identical(other.steamAppId, steamAppId) || other.steamAppId == steamAppId)&&(identical(other.totalMinutes, totalMinutes) || other.totalMinutes == totalMinutes)&&(identical(other.lastPlayed, lastPlayed) || other.lastPlayed == lastPlayed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,title,platform,genre,status,progress,progressNote,rating,review,note,createdAt,purchaseDate,price,boughtOnSale,coverPath,coverUrl,currentChapter,totalChapters,steamAppId,totalMinutes,lastPlayed]);
}

@override
String toString() {
    return 'GameModel(id: $id, title: $title, platform: $platform, genre: $genre, status: $status, progress: $progress, progressNote: $progressNote, rating: $rating, review: $review, note: $note, createdAt: $createdAt, purchaseDate: $purchaseDate, price: $price, boughtOnSale: $boughtOnSale, coverPath: $coverPath, coverUrl: $coverUrl, currentChapter: $currentChapter, totalChapters: $totalChapters, steamAppId: $steamAppId, totalMinutes: $totalMinutes, lastPlayed: $lastPlayed)';
}


}

/// @nodoc
abstract mixin class _$GameModelCopyWith<$Res> implements $GameModelCopyWith<$Res> {
  factory _$GameModelCopyWith(_GameModel value, $Res Function(_GameModel) _then) = __$GameModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String title, String platform, String? genre,@GameStatusConverter() GameStatus status, int progress,@JsonKey(name: 'progress_note') String? progressNote, int? rating, String? review, String? note,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'purchase_date') DateTime? purchaseDate, int? price,@JsonKey(name: 'bought_on_sale')@BoolIntConverter() bool boughtOnSale,@JsonKey(name: 'cover_path') String? coverPath,@JsonKey(name: 'cover_url') String? coverUrl,@JsonKey(name: 'current_chapter') int? currentChapter,@JsonKey(name: 'total_chapters') int? totalChapters,@JsonKey(name: 'steam_app_id') int? steamAppId,@JsonKey(name: 'total_minutes') int totalMinutes,@JsonKey(name: 'last_played') DateTime? lastPlayed
});




}
/// @nodoc
class __$GameModelCopyWithImpl<$Res>
    implements _$GameModelCopyWith<$Res> {
  __$GameModelCopyWithImpl(this._self, this._then);

  final _GameModel _self;
  final $Res Function(_GameModel) _then;

/// Create a copy of GameModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = null,Object? platform = null,Object? genre = freezed,Object? status = null,Object? progress = null,Object? progressNote = freezed,Object? rating = freezed,Object? review = freezed,Object? note = freezed,Object? createdAt = null,Object? purchaseDate = freezed,Object? price = freezed,Object? boughtOnSale = null,Object? coverPath = freezed,Object? coverUrl = freezed,Object? currentChapter = freezed,Object? totalChapters = freezed,Object? steamAppId = freezed,Object? totalMinutes = null,Object? lastPlayed = freezed,}) {
  return _then(_GameModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,genre: freezed == genre ? _self.genre : genre // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as int,progressNote: freezed == progressNote ? _self.progressNote : progressNote // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,purchaseDate: freezed == purchaseDate ? _self.purchaseDate : purchaseDate // ignore: cast_nullable_to_non_nullable
as DateTime?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,boughtOnSale: null == boughtOnSale ? _self.boughtOnSale : boughtOnSale // ignore: cast_nullable_to_non_nullable
as bool,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,currentChapter: freezed == currentChapter ? _self.currentChapter : currentChapter // ignore: cast_nullable_to_non_nullable
as int?,totalChapters: freezed == totalChapters ? _self.totalChapters : totalChapters // ignore: cast_nullable_to_non_nullable
as int?,steamAppId: freezed == steamAppId ? _self.steamAppId : steamAppId // ignore: cast_nullable_to_non_nullable
as int?,totalMinutes: null == totalMinutes ? _self.totalMinutes : totalMinutes // ignore: cast_nullable_to_non_nullable
as int,lastPlayed: freezed == lastPlayed ? _self.lastPlayed : lastPlayed // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
