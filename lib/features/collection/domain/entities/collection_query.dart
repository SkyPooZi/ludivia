import 'package:equatable/equatable.dart';

import '../../../game/domain/entities/game_status.dart';
import 'collection_sort.dart';

class CollectionQuery extends Equatable {
  const CollectionQuery({
    this.status,
    this.search = '',
    this.sort = CollectionSort.lastPlayed,
  });

  final GameStatus? status;
  final String search;
  final CollectionSort sort;

  @override
  List<Object?> get props => [status, search, sort];
}
