part of 'collection_bloc.dart';

@freezed
abstract class CollectionEvent with _$CollectionEvent {
  const factory CollectionEvent.started() = StartedCollectionEvent;

  const factory CollectionEvent.refreshed() = RefreshedCollectionEvent;

  const factory CollectionEvent.filterChanged(GameStatus? status) =
      FilterChangedCollectionEvent;

  const factory CollectionEvent.sortChanged(CollectionSort sort) =
      SortChangedCollectionEvent;

  const factory CollectionEvent.searchToggled() = SearchToggledCollectionEvent;

  const factory CollectionEvent.searchChanged(String query) =
      SearchChangedCollectionEvent;

  const factory CollectionEvent.gameDeleted(int gameId) =
      GameDeletedCollectionEvent;
}
