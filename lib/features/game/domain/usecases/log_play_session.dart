import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/helper/validate_helper.dart';
import '../entities/play_session_entity.dart';
import '../repositories/game_repository.dart';

class LogPlaySession {
  final GameRepository gameRepository;

  LogPlaySession({required this.gameRepository});

  Future<Either<NetworkException, Unit>> execute({
    required PlaySessionEntity session,
    required int progress,
    String? progressNote,
  }) async {
    if (!ValidateHelper.isValidDuration(session.durationMinutes)) {
      return Left(NetworkException(message: 'Durasi harus lebih dari 0 menit'));
    }
    if (!ValidateHelper.isValidProgress(progress)) {
      return Left(NetworkException(message: 'Progres harus antara 0 dan 100'));
    }
    final today = DateTime.now();
    final endOfToday = DateTime(today.year, today.month, today.day, 23, 59, 59);
    if (session.date.isAfter(endOfToday)) {
      return Left(
        NetworkException(message: 'Tanggal sesi tidak boleh di masa depan'),
      );
    }
    return await gameRepository.logSession(
      session,
      progress: progress,
      progressNote: progressNote?.trim(),
    );
  }
}
