import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/steam_credentials_entity.dart';
import '../../../../../domain/entities/steam_import_result_entity.dart';
import '../../../../../domain/usecases/clear_steam_credentials.dart';
import '../../../../../domain/usecases/get_steam_status.dart';
import '../../../../../domain/usecases/import_steam_games.dart';
import '../../../../../domain/usecases/save_steam_credentials.dart';

part 'steam_event.dart';

part 'steam_state.dart';

part 'steam_bloc.freezed.dart';

class SteamBloc extends Bloc<SteamEvent, SteamState> {
  final GetSteamStatus getSteamStatus;
  final SaveSteamCredentials saveSteamCredentials;
  final ClearSteamCredentials clearSteamCredentials;
  final ImportSteamGames importSteamGames;

  SteamBloc({
    required this.getSteamStatus,
    required this.saveSteamCredentials,
    required this.clearSteamCredentials,
    required this.importSteamGames,
  }) : super(const SteamInitial()) {
    on<StartedSteamEvent>((event, emit) async {
      emit(const SteamLoading());
      final result = await getSteamStatus.execute();
      result.fold(
        (failure) => emit(SteamError(failure: failure)),
        (status) => emit(
          SteamLoaded(
            credentials: status.credentials,
            lastImportAt: status.lastImportAt,
          ),
        ),
      );
    });

    on<CredentialsSubmittedSteamEvent>((event, emit) async {
      final current = state;
      if (current is! SteamLoaded) return;
      emit(current.copyWith(saving: true, errorMessage: null));
      final result = await saveSteamCredentials.execute(
        steamId: event.steamId,
        apiKey: event.apiKey,
      );
      await result.fold(
        (failure) async => emit(
          _withFeedback(
            current.copyWith(saving: false),
            failure.message,
            isError: true,
          ),
        ),
        (_) async {
          final creds = await _readCredentials();
          emit(current.copyWith(saving: false, credentials: creds));
          if (event.importAfter) {
            await _runImport(emit);
          } else {
            emit(_withFeedback(state as SteamLoaded, 'Akun Steam disimpan'));
          }
        },
      );
    });

    on<ImportRequestedSteamEvent>((event, emit) async {
      await _runImport(emit);
    });

    on<DisconnectedSteamEvent>((event, emit) async {
      final current = state;
      if (current is! SteamLoaded) return;
      await clearSteamCredentials.execute();
      emit(
        _withFeedback(
          current.copyWith(
            credentials: null,
            lastImportAt: null,
            result: null,
            errorMessage: null,
          ),
          'Akun Steam diputuskan. Game yang sudah diimpor tetap ada di koleksi.',
        ),
      );
    });
  }

  Future<SteamCredentialsEntity?> _readCredentials() async {
    final status = await getSteamStatus.execute();
    return status.fold((_) => null, (s) => s.credentials);
  }

  SteamLoaded _withFeedback(
    SteamLoaded base,
    String message, {
    bool isError = false,
  }) {
    return base.copyWith(
      feedback: message,
      feedbackIsError: isError,
      feedbackId: base.feedbackId + 1,
    );
  }

  Future<void> _runImport(Emitter<SteamState> emit) async {
    final current = state;
    if (current is! SteamLoaded) return;
    emit(current.copyWith(importing: true, errorMessage: null, result: null));
    final result = await importSteamGames.execute();
    final SteamImportResultEntity? imported = result.fold(
      (_) => null,
      (r) => r,
    );
    if (imported == null) {
      final message = result.fold((f) => f.message, (_) => '');
      emit(
        (state as SteamLoaded).copyWith(
          importing: false,
          errorMessage: message,
        ),
      );
      return;
    }
    final creds = await _readCredentials();
    emit(
      _withFeedback(
        (state as SteamLoaded).copyWith(
          importing: false,
          result: imported,
          lastImportAt: imported.importedAt,
          credentials: creds,
        ),
        '${imported.total} game diproses dari Steam',
      ),
    );
  }
}
