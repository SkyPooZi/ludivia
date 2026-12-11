// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CollectionEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CollectionEvent()';
}


}

/// @nodoc
class $CollectionEventCopyWith<$Res>  {
$CollectionEventCopyWith(CollectionEvent _, $Res Function(CollectionEvent) __);
}


/// Adds pattern-matching-related methods to [CollectionEvent].
extension CollectionEventPatterns on CollectionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartedCollectionEvent value)?  started,TResult Function( RefreshedCollectionEvent value)?  refreshed,TResult Function( FilterChangedCollectionEvent value)?  filterChanged,TResult Function( SortChangedCollectionEvent value)?  sortChanged,TResult Function( SearchToggledCollectionEvent value)?  searchToggled,TResult Function( SearchChangedCollectionEvent value)?  searchChanged,TResult Function( GameDeletedCollectionEvent value)?  gameDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartedCollectionEvent() when started != null:
return started(_that);case RefreshedCollectionEvent() when refreshed != null:
return refreshed(_that);case FilterChangedCollectionEvent() when filterChanged != null:
return filterChanged(_that);case SortChangedCollectionEvent() when sortChanged != null:
return sortChanged(_that);case SearchToggledCollectionEvent() when searchToggled != null:
return searchToggled(_that);case SearchChangedCollectionEvent() when searchChanged != null:
return searchChanged(_that);case GameDeletedCollectionEvent() when gameDeleted != null:
return gameDeleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartedCollectionEvent value)  started,required TResult Function( RefreshedCollectionEvent value)  refreshed,required TResult Function( FilterChangedCollectionEvent value)  filterChanged,required TResult Function( SortChangedCollectionEvent value)  sortChanged,required TResult Function( SearchToggledCollectionEvent value)  searchToggled,required TResult Function( SearchChangedCollectionEvent value)  searchChanged,required TResult Function( GameDeletedCollectionEvent value)  gameDeleted,}){
final _that = this;
switch (_that) {
case StartedCollectionEvent():
return started(_that);case RefreshedCollectionEvent():
return refreshed(_that);case FilterChangedCollectionEvent():
return filterChanged(_that);case SortChangedCollectionEvent():
return sortChanged(_that);case SearchToggledCollectionEvent():
return searchToggled(_that);case SearchChangedCollectionEvent():
return searchChanged(_that);case GameDeletedCollectionEvent():
return gameDeleted(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartedCollectionEvent value)?  started,TResult? Function( RefreshedCollectionEvent value)?  refreshed,TResult? Function( FilterChangedCollectionEvent value)?  filterChanged,TResult? Function( SortChangedCollectionEvent value)?  sortChanged,TResult? Function( SearchToggledCollectionEvent value)?  searchToggled,TResult? Function( SearchChangedCollectionEvent value)?  searchChanged,TResult? Function( GameDeletedCollectionEvent value)?  gameDeleted,}){
final _that = this;
switch (_that) {
case StartedCollectionEvent() when started != null:
return started(_that);case RefreshedCollectionEvent() when refreshed != null:
return refreshed(_that);case FilterChangedCollectionEvent() when filterChanged != null:
return filterChanged(_that);case SortChangedCollectionEvent() when sortChanged != null:
return sortChanged(_that);case SearchToggledCollectionEvent() when searchToggled != null:
return searchToggled(_that);case SearchChangedCollectionEvent() when searchChanged != null:
return searchChanged(_that);case GameDeletedCollectionEvent() when gameDeleted != null:
return gameDeleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( GameStatus? status)?  filterChanged,TResult Function( CollectionSort sort)?  sortChanged,TResult Function()?  searchToggled,TResult Function( String query)?  searchChanged,TResult Function( int gameId)?  gameDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartedCollectionEvent() when started != null:
return started();case RefreshedCollectionEvent() when refreshed != null:
return refreshed();case FilterChangedCollectionEvent() when filterChanged != null:
return filterChanged(_that.status);case SortChangedCollectionEvent() when sortChanged != null:
return sortChanged(_that.sort);case SearchToggledCollectionEvent() when searchToggled != null:
return searchToggled();case SearchChangedCollectionEvent() when searchChanged != null:
return searchChanged(_that.query);case GameDeletedCollectionEvent() when gameDeleted != null:
return gameDeleted(_that.gameId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( GameStatus? status)  filterChanged,required TResult Function( CollectionSort sort)  sortChanged,required TResult Function()  searchToggled,required TResult Function( String query)  searchChanged,required TResult Function( int gameId)  gameDeleted,}) {final _that = this;
switch (_that) {
case StartedCollectionEvent():
return started();case RefreshedCollectionEvent():
return refreshed();case FilterChangedCollectionEvent():
return filterChanged(_that.status);case SortChangedCollectionEvent():
return sortChanged(_that.sort);case SearchToggledCollectionEvent():
return searchToggled();case SearchChangedCollectionEvent():
return searchChanged(_that.query);case GameDeletedCollectionEvent():
return gameDeleted(_that.gameId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( GameStatus? status)?  filterChanged,TResult? Function( CollectionSort sort)?  sortChanged,TResult? Function()?  searchToggled,TResult? Function( String query)?  searchChanged,TResult? Function( int gameId)?  gameDeleted,}) {final _that = this;
switch (_that) {
case StartedCollectionEvent() when started != null:
return started();case RefreshedCollectionEvent() when refreshed != null:
return refreshed();case FilterChangedCollectionEvent() when filterChanged != null:
return filterChanged(_that.status);case SortChangedCollectionEvent() when sortChanged != null:
return sortChanged(_that.sort);case SearchToggledCollectionEvent() when searchToggled != null:
return searchToggled();case SearchChangedCollectionEvent() when searchChanged != null:
return searchChanged(_that.query);case GameDeletedCollectionEvent() when gameDeleted != null:
return gameDeleted(_that.gameId);case _:
  return null;

}
}

}

/// @nodoc


class StartedCollectionEvent implements CollectionEvent {
  const StartedCollectionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StartedCollectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CollectionEvent.started()';
}


}




/// @nodoc


class RefreshedCollectionEvent implements CollectionEvent {
  const RefreshedCollectionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshedCollectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CollectionEvent.refreshed()';
}


}




/// @nodoc


class FilterChangedCollectionEvent implements CollectionEvent {
  const FilterChangedCollectionEvent(this.status);
  

 final  GameStatus? status;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterChangedCollectionEventCopyWith<FilterChangedCollectionEvent> get copyWith => _$FilterChangedCollectionEventCopyWithImpl<FilterChangedCollectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterChangedCollectionEvent&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'CollectionEvent.filterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class $FilterChangedCollectionEventCopyWith<$Res> implements $CollectionEventCopyWith<$Res> {
  factory $FilterChangedCollectionEventCopyWith(FilterChangedCollectionEvent value, $Res Function(FilterChangedCollectionEvent) _then) = _$FilterChangedCollectionEventCopyWithImpl;
@useResult
$Res call({
 GameStatus? status
});




}
/// @nodoc
class _$FilterChangedCollectionEventCopyWithImpl<$Res>
    implements $FilterChangedCollectionEventCopyWith<$Res> {
  _$FilterChangedCollectionEventCopyWithImpl(this._self, this._then);

  final FilterChangedCollectionEvent _self;
  final $Res Function(FilterChangedCollectionEvent) _then;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(FilterChangedCollectionEvent(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GameStatus?,
  ));
}


}

/// @nodoc


class SortChangedCollectionEvent implements CollectionEvent {
  const SortChangedCollectionEvent(this.sort);
  

 final  CollectionSort sort;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortChangedCollectionEventCopyWith<SortChangedCollectionEvent> get copyWith => _$SortChangedCollectionEventCopyWithImpl<SortChangedCollectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SortChangedCollectionEvent&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sort);
}

@override
String toString() {
    return 'CollectionEvent.sortChanged(sort: $sort)';
}


}

/// @nodoc
abstract mixin class $SortChangedCollectionEventCopyWith<$Res> implements $CollectionEventCopyWith<$Res> {
  factory $SortChangedCollectionEventCopyWith(SortChangedCollectionEvent value, $Res Function(SortChangedCollectionEvent) _then) = _$SortChangedCollectionEventCopyWithImpl;
@useResult
$Res call({
 CollectionSort sort
});




}
/// @nodoc
class _$SortChangedCollectionEventCopyWithImpl<$Res>
    implements $SortChangedCollectionEventCopyWith<$Res> {
  _$SortChangedCollectionEventCopyWithImpl(this._self, this._then);

  final SortChangedCollectionEvent _self;
  final $Res Function(SortChangedCollectionEvent) _then;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sort = null,}) {
  return _then(SortChangedCollectionEvent(
null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,
  ));
}


}

/// @nodoc


class SearchToggledCollectionEvent implements CollectionEvent {
  const SearchToggledCollectionEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchToggledCollectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CollectionEvent.searchToggled()';
}


}




/// @nodoc


class SearchChangedCollectionEvent implements CollectionEvent {
  const SearchChangedCollectionEvent(this.query);
  

 final  String query;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchChangedCollectionEventCopyWith<SearchChangedCollectionEvent> get copyWith => _$SearchChangedCollectionEventCopyWithImpl<SearchChangedCollectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchChangedCollectionEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CollectionEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchChangedCollectionEventCopyWith<$Res> implements $CollectionEventCopyWith<$Res> {
  factory $SearchChangedCollectionEventCopyWith(SearchChangedCollectionEvent value, $Res Function(SearchChangedCollectionEvent) _then) = _$SearchChangedCollectionEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchChangedCollectionEventCopyWithImpl<$Res>
    implements $SearchChangedCollectionEventCopyWith<$Res> {
  _$SearchChangedCollectionEventCopyWithImpl(this._self, this._then);

  final SearchChangedCollectionEvent _self;
  final $Res Function(SearchChangedCollectionEvent) _then;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchChangedCollectionEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GameDeletedCollectionEvent implements CollectionEvent {
  const GameDeletedCollectionEvent(this.gameId);
  

 final  int gameId;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameDeletedCollectionEventCopyWith<GameDeletedCollectionEvent> get copyWith => _$GameDeletedCollectionEventCopyWithImpl<GameDeletedCollectionEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameDeletedCollectionEvent&&(identical(other.gameId, gameId) || other.gameId == gameId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,gameId);
}

@override
String toString() {
    return 'CollectionEvent.gameDeleted(gameId: $gameId)';
}


}

/// @nodoc
abstract mixin class $GameDeletedCollectionEventCopyWith<$Res> implements $CollectionEventCopyWith<$Res> {
  factory $GameDeletedCollectionEventCopyWith(GameDeletedCollectionEvent value, $Res Function(GameDeletedCollectionEvent) _then) = _$GameDeletedCollectionEventCopyWithImpl;
@useResult
$Res call({
 int gameId
});




}
/// @nodoc
class _$GameDeletedCollectionEventCopyWithImpl<$Res>
    implements $GameDeletedCollectionEventCopyWith<$Res> {
  _$GameDeletedCollectionEventCopyWithImpl(this._self, this._then);

  final GameDeletedCollectionEvent _self;
  final $Res Function(GameDeletedCollectionEvent) _then;

/// Create a copy of CollectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gameId = null,}) {
  return _then(GameDeletedCollectionEvent(
null == gameId ? _self.gameId : gameId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CollectionState {

 GameStatus? get filter; CollectionSort get sort; String get search; bool get searching;
/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionStateCopyWith<CollectionState> get copyWith => _$CollectionStateCopyWithImpl<CollectionState>(this as CollectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CollectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionState&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.searching, _this.searching) || other.searching == _this.searching));
}


@override
int get hashCode {
  final _this = this as CollectionState;
  return Object.hash(runtimeType,_this.filter,_this.sort,_this.search,_this.searching);
}

@override
String toString() {
  final _this = this as CollectionState;
  return 'CollectionState(filter: ${_this.filter}, sort: ${_this.sort}, search: ${_this.search}, searching: ${_this.searching})';
}


}

/// @nodoc
abstract mixin class $CollectionStateCopyWith<$Res>  {
  factory $CollectionStateCopyWith(CollectionState value, $Res Function(CollectionState) _then) = _$CollectionStateCopyWithImpl;
@useResult
$Res call({
 GameStatus? filter, CollectionSort sort, String search, bool searching
});




}
/// @nodoc
class _$CollectionStateCopyWithImpl<$Res>
    implements $CollectionStateCopyWith<$Res> {
  _$CollectionStateCopyWithImpl(this._self, this._then);

  final CollectionState _self;
  final $Res Function(CollectionState) _then;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = freezed,Object? sort = null,Object? search = null,Object? searching = null,}) {
  return _then(_self.copyWith(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as GameStatus?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionState].
extension CollectionStatePatterns on CollectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CollectionInitial value)?  initial,TResult Function( CollectionLoading value)?  loading,TResult Function( CollectionError value)?  error,TResult Function( CollectionLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CollectionInitial() when initial != null:
return initial(_that);case CollectionLoading() when loading != null:
return loading(_that);case CollectionError() when error != null:
return error(_that);case CollectionLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CollectionInitial value)  initial,required TResult Function( CollectionLoading value)  loading,required TResult Function( CollectionError value)  error,required TResult Function( CollectionLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CollectionInitial():
return initial(_that);case CollectionLoading():
return loading(_that);case CollectionError():
return error(_that);case CollectionLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CollectionInitial value)?  initial,TResult? Function( CollectionLoading value)?  loading,TResult? Function( CollectionError value)?  error,TResult? Function( CollectionLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CollectionInitial() when initial != null:
return initial(_that);case CollectionLoading() when loading != null:
return loading(_that);case CollectionError() when error != null:
return error(_that);case CollectionLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  initial,TResult Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  loading,TResult Function( NetworkException failure,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  error,TResult Function( List<GameEntity> games,  CollectionSummaryEntity summary,  GameEntity? continueGame,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching,  String? feedback,  int feedbackId)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CollectionInitial() when initial != null:
return initial(_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoading() when loading != null:
return loading(_that.filter,_that.sort,_that.search,_that.searching);case CollectionError() when error != null:
return error(_that.failure,_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoaded() when loaded != null:
return loaded(_that.games,_that.summary,_that.continueGame,_that.filter,_that.sort,_that.search,_that.searching,_that.feedback,_that.feedbackId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)  initial,required TResult Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)  loading,required TResult Function( NetworkException failure,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching)  error,required TResult Function( List<GameEntity> games,  CollectionSummaryEntity summary,  GameEntity? continueGame,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching,  String? feedback,  int feedbackId)  loaded,}) {final _that = this;
switch (_that) {
case CollectionInitial():
return initial(_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoading():
return loading(_that.filter,_that.sort,_that.search,_that.searching);case CollectionError():
return error(_that.failure,_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoaded():
return loaded(_that.games,_that.summary,_that.continueGame,_that.filter,_that.sort,_that.search,_that.searching,_that.feedback,_that.feedbackId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  initial,TResult? Function( GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  loading,TResult? Function( NetworkException failure,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching)?  error,TResult? Function( List<GameEntity> games,  CollectionSummaryEntity summary,  GameEntity? continueGame,  GameStatus? filter,  CollectionSort sort,  String search,  bool searching,  String? feedback,  int feedbackId)?  loaded,}) {final _that = this;
switch (_that) {
case CollectionInitial() when initial != null:
return initial(_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoading() when loading != null:
return loading(_that.filter,_that.sort,_that.search,_that.searching);case CollectionError() when error != null:
return error(_that.failure,_that.filter,_that.sort,_that.search,_that.searching);case CollectionLoaded() when loaded != null:
return loaded(_that.games,_that.summary,_that.continueGame,_that.filter,_that.sort,_that.search,_that.searching,_that.feedback,_that.feedbackId);case _:
  return null;

}
}

}

/// @nodoc


class CollectionInitial extends CollectionState {
  const CollectionInitial({this.filter, this.sort = CollectionSort.lastPlayed, this.search = '', this.searching = false}): super._();
  

@override final  GameStatus? filter;
@override@JsonKey() final  CollectionSort sort;
@override@JsonKey() final  String search;
@override@JsonKey() final  bool searching;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionInitialCopyWith<CollectionInitial> get copyWith => _$CollectionInitialCopyWithImpl<CollectionInitial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionInitial&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.search, search) || other.search == search)&&(identical(other.searching, searching) || other.searching == searching));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter,sort,search,searching);
}

@override
String toString() {
    return 'CollectionState.initial(filter: $filter, sort: $sort, search: $search, searching: $searching)';
}


}

/// @nodoc
abstract mixin class $CollectionInitialCopyWith<$Res> implements $CollectionStateCopyWith<$Res> {
  factory $CollectionInitialCopyWith(CollectionInitial value, $Res Function(CollectionInitial) _then) = _$CollectionInitialCopyWithImpl;
@override @useResult
$Res call({
 GameStatus? filter, CollectionSort sort, String search, bool searching
});




}
/// @nodoc
class _$CollectionInitialCopyWithImpl<$Res>
    implements $CollectionInitialCopyWith<$Res> {
  _$CollectionInitialCopyWithImpl(this._self, this._then);

  final CollectionInitial _self;
  final $Res Function(CollectionInitial) _then;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = freezed,Object? sort = null,Object? search = null,Object? searching = null,}) {
  return _then(CollectionInitial(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as GameStatus?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CollectionLoading extends CollectionState {
  const CollectionLoading({this.filter, this.sort = CollectionSort.lastPlayed, this.search = '', this.searching = false}): super._();
  

@override final  GameStatus? filter;
@override@JsonKey() final  CollectionSort sort;
@override@JsonKey() final  String search;
@override@JsonKey() final  bool searching;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionLoadingCopyWith<CollectionLoading> get copyWith => _$CollectionLoadingCopyWithImpl<CollectionLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionLoading&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.search, search) || other.search == search)&&(identical(other.searching, searching) || other.searching == searching));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter,sort,search,searching);
}

@override
String toString() {
    return 'CollectionState.loading(filter: $filter, sort: $sort, search: $search, searching: $searching)';
}


}

/// @nodoc
abstract mixin class $CollectionLoadingCopyWith<$Res> implements $CollectionStateCopyWith<$Res> {
  factory $CollectionLoadingCopyWith(CollectionLoading value, $Res Function(CollectionLoading) _then) = _$CollectionLoadingCopyWithImpl;
@override @useResult
$Res call({
 GameStatus? filter, CollectionSort sort, String search, bool searching
});




}
/// @nodoc
class _$CollectionLoadingCopyWithImpl<$Res>
    implements $CollectionLoadingCopyWith<$Res> {
  _$CollectionLoadingCopyWithImpl(this._self, this._then);

  final CollectionLoading _self;
  final $Res Function(CollectionLoading) _then;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = freezed,Object? sort = null,Object? search = null,Object? searching = null,}) {
  return _then(CollectionLoading(
filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as GameStatus?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CollectionError extends CollectionState {
  const CollectionError({required this.failure, this.filter, this.sort = CollectionSort.lastPlayed, this.search = '', this.searching = false}): super._();
  

 final  NetworkException failure;
@override final  GameStatus? filter;
@override@JsonKey() final  CollectionSort sort;
@override@JsonKey() final  String search;
@override@JsonKey() final  bool searching;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionErrorCopyWith<CollectionError> get copyWith => _$CollectionErrorCopyWithImpl<CollectionError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionError&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.search, search) || other.search == search)&&(identical(other.searching, searching) || other.searching == searching));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure,filter,sort,search,searching);
}

@override
String toString() {
    return 'CollectionState.error(failure: $failure, filter: $filter, sort: $sort, search: $search, searching: $searching)';
}


}

/// @nodoc
abstract mixin class $CollectionErrorCopyWith<$Res> implements $CollectionStateCopyWith<$Res> {
  factory $CollectionErrorCopyWith(CollectionError value, $Res Function(CollectionError) _then) = _$CollectionErrorCopyWithImpl;
@override @useResult
$Res call({
 NetworkException failure, GameStatus? filter, CollectionSort sort, String search, bool searching
});




}
/// @nodoc
class _$CollectionErrorCopyWithImpl<$Res>
    implements $CollectionErrorCopyWith<$Res> {
  _$CollectionErrorCopyWithImpl(this._self, this._then);

  final CollectionError _self;
  final $Res Function(CollectionError) _then;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? filter = freezed,Object? sort = null,Object? search = null,Object? searching = null,}) {
  return _then(CollectionError(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkException,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as GameStatus?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CollectionLoaded extends CollectionState {
  const CollectionLoaded({required  List<GameEntity> games, required this.summary, this.continueGame, this.filter, this.sort = CollectionSort.lastPlayed, this.search = '', this.searching = false, this.feedback, this.feedbackId = 0}): _games = games,super._();
  

 final  List<GameEntity> _games;
 List<GameEntity> get games {
  if (_games is EqualUnmodifiableListView) return _games;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_games);
}

 final  CollectionSummaryEntity summary;
 final  GameEntity? continueGame;
@override final  GameStatus? filter;
@override@JsonKey() final  CollectionSort sort;
@override@JsonKey() final  String search;
@override@JsonKey() final  bool searching;
 final  String? feedback;
@JsonKey() final  int feedbackId;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionLoadedCopyWith<CollectionLoaded> get copyWith => _$CollectionLoadedCopyWithImpl<CollectionLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionLoaded&&const DeepCollectionEquality().equals(other.games, _games)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.continueGame, continueGame) || other.continueGame == continueGame)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.search, search) || other.search == search)&&(identical(other.searching, searching) || other.searching == searching)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackId, feedbackId) || other.feedbackId == feedbackId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_games),summary,continueGame,filter,sort,search,searching,feedback,feedbackId);
}

@override
String toString() {
    return 'CollectionState.loaded(games: $games, summary: $summary, continueGame: $continueGame, filter: $filter, sort: $sort, search: $search, searching: $searching, feedback: $feedback, feedbackId: $feedbackId)';
}


}

/// @nodoc
abstract mixin class $CollectionLoadedCopyWith<$Res> implements $CollectionStateCopyWith<$Res> {
  factory $CollectionLoadedCopyWith(CollectionLoaded value, $Res Function(CollectionLoaded) _then) = _$CollectionLoadedCopyWithImpl;
@override @useResult
$Res call({
 List<GameEntity> games, CollectionSummaryEntity summary, GameEntity? continueGame, GameStatus? filter, CollectionSort sort, String search, bool searching, String? feedback, int feedbackId
});




}
/// @nodoc
class _$CollectionLoadedCopyWithImpl<$Res>
    implements $CollectionLoadedCopyWith<$Res> {
  _$CollectionLoadedCopyWithImpl(this._self, this._then);

  final CollectionLoaded _self;
  final $Res Function(CollectionLoaded) _then;

/// Create a copy of CollectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? games = null,Object? summary = null,Object? continueGame = freezed,Object? filter = freezed,Object? sort = null,Object? search = null,Object? searching = null,Object? feedback = freezed,Object? feedbackId = null,}) {
  return _then(CollectionLoaded(
games: null == games ? _self._games : games // ignore: cast_nullable_to_non_nullable
as List<GameEntity>,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as CollectionSummaryEntity,continueGame: freezed == continueGame ? _self.continueGame : continueGame // ignore: cast_nullable_to_non_nullable
as GameEntity?,filter: freezed == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as GameStatus?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as CollectionSort,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,searching: null == searching ? _self.searching : searching // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackId: null == feedbackId ? _self.feedbackId : feedbackId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
