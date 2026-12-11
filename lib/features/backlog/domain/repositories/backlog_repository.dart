import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backlog_entity.dart';

class BacklogParams extends Equatable {
  const BacklogParams({this.currentPickId, this.shuffle = false});

  final int? currentPickId;

  final bool shuffle;

  @override
  List<Object?> get props => [currentPickId, shuffle];
}

abstract class BacklogRepository {
  Future<Either<NetworkException, BacklogEntity>> getBacklog(
    BacklogParams params,
  );

  Future<Either<NetworkException, Unit>> startPlaying(int gameId);
}
