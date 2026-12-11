part of 'collection_bloc.dart';

@freezed
abstract class CollectionState with _$CollectionState {
  const CollectionState._();

  const factory CollectionState.initial({
    GameStatus? filter,
    @Default(CollectionSort.lastPlayed) CollectionSort sort,
    @Default('') String search,
    @Default(false) bool searching,
  }) = CollectionInitial;

  const factory CollectionState.loading({
    GameStatus? filter,
    @Default(CollectionSort.lastPlayed) CollectionSort sort,
    @Default('') String search,
    @Default(false) bool searching,
  }) = CollectionLoading;

  const factory CollectionState.error({
    required NetworkException failure,
    GameStatus? filter,
    @Default(CollectionSort.lastPlayed) CollectionSort sort,
    @Default('') String search,
    @Default(false) bool searching,
  }) = CollectionError;

  const factory CollectionState.loaded({
    required List<GameEntity> games,
    required CollectionSummaryEntity summary,
    GameEntity? continueGame,
    GameStatus? filter,
    @Default(CollectionSort.lastPlayed) CollectionSort sort,
    @Default('') String search,
    @Default(false) bool searching,
    String? feedback,
    @Default(0) int feedbackId,
  }) = CollectionLoaded;

  CollectionQuery get query =>
      CollectionQuery(status: filter, search: search, sort: sort);

  bool get isFiltering => filter != null || search.trim().isNotEmpty;
}
