import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/collection_summary_entity.dart';
import '../repositories/collection_repository.dart';

class GetCollectionSummary {
  final CollectionRepository collectionRepository;

  GetCollectionSummary({required this.collectionRepository});

  Future<Either<NetworkException, CollectionSummaryEntity>> execute() async {
    return await collectionRepository.getSummary();
  }
}
