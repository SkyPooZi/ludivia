import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../../../core/storage/cover_storage_service.dart';
import '../../../../../domain/entities/game_entity.dart';
import '../../../../../domain/usecases/add_game.dart';
import '../../../../../domain/usecases/get_game.dart';
import '../../../../../domain/usecases/update_game.dart';

part 'game_form_event.dart';

part 'game_form_state.dart';

part 'game_form_bloc.freezed.dart';

class GameFormBloc extends Bloc<GameFormEvent, GameFormState> {
  final GetGame getGame;
  final AddGame addGame;
  final UpdateGame updateGame;
  final CoverStorageService coverStorage;
  int _loadCount = 0;

  GameFormBloc({
    required this.getGame,
    required this.addGame,
    required this.updateGame,
    required this.coverStorage,
  }) : super(const GameFormInitial()) {
    on<StartedGameFormEvent>((event, emit) async {
      final id = event.gameId;
      final loadId = ++_loadCount;
      if (id == null) {
        emit(GameFormLoaded(loadId: loadId));
        return;
      }
      emit(const GameFormLoading());
      final result = await getGame.execute(id: id);
      result.fold(
        (failure) => emit(GameFormError(failure: failure)),
        (game) => emit(GameFormLoaded(game: game, loadId: loadId)),
      );
    });

    on<SubmittedGameFormEvent>((event, emit) async {
      final current = state;
      if (current is! GameFormLoaded) return;
      emit(current.copyWith(saving: true));

      var draft = event.draft;
      final source = event.newCoverSourcePath;
      if (source != null) {
        try {
          draft = draft.copyWith(coverPath: await coverStorage.persist(source));
        } catch (_) {
          emit(
            current.copyWith(
              saving: false,
              errorMessage: 'Gagal menyimpan cover. Coba pilih gambar lain.',
              errorId: current.errorId + 1,
            ),
          );
          return;
        }
      }

      final isEdit = draft.id != null;
      final result = isEdit
          ? (await updateGame.execute(game: draft)).map((_) => 0)
          : await addGame.execute(game: draft);

      result.fold(
        (failure) => emit(
          current.copyWith(
            saving: false,
            errorMessage: failure.message,
            errorId: current.errorId + 1,
          ),
        ),
        (_) => emit(GameFormSaved(isEdit: isEdit)),
      );
    });
  }
}
