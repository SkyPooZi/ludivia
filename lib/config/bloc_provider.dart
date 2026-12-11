import 'package:flutter_bloc/flutter_bloc.dart';

import '../common/bloc/text_field/text_field_cubit.dart';
import '../common/bloc/theme/theme_cubit.dart';
import '../core/database/database_instance.dart';
import '../core/storage/cover_storage_service_impl.dart';
import '../features/backup/data/datasources/local/backup_local_data_source_impl.dart';
import '../features/backup/data/datasources/remote/backup_remote_data_source_impl.dart';
import '../features/backup/data/repositories/backup_repository_impl.dart';
import '../features/backup/domain/usecases/backup_data.dart';
import '../features/backup/domain/usecases/get_backup_status.dart';
import '../features/backup/domain/usecases/register_backup.dart';
import '../features/backup/domain/usecases/restore_data.dart';
import '../features/backup/domain/usecases/sign_in_backup.dart';
import '../features/backup/domain/usecases/sign_out_backup.dart';
import '../features/backup/presentation/pages/backup/bloc/backup/backup_bloc.dart';
import '../features/game/domain/usecases/add_game.dart';
import '../features/game/domain/usecases/delete_play_session.dart';
import '../features/game/domain/usecases/get_game.dart';
import '../features/game/domain/usecases/get_play_sessions.dart';
import '../features/game/domain/usecases/log_play_session.dart';
import '../features/game/domain/usecases/save_rating.dart';
import '../features/game/domain/usecases/update_game.dart';
import '../features/game/domain/usecases/update_game_status.dart';
import '../features/game/presentation/pages/game_detail/bloc/game_detail/game_detail_bloc.dart';
import '../features/game/presentation/pages/game_form/bloc/game_form/game_form_bloc.dart';
import '../features/steam/data/datasources/local/steam_local_data_source_impl.dart';
import '../features/steam/data/datasources/remote/steam_remote_data_source_impl.dart';
import '../features/steam/data/repositories/steam_repository_impl.dart';
import '../features/steam/domain/usecases/clear_steam_credentials.dart';
import '../features/steam/domain/usecases/get_steam_status.dart';
import '../features/steam/domain/usecases/import_steam_games.dart';
import '../features/steam/domain/usecases/save_steam_credentials.dart';
import '../features/steam/presentation/pages/steam/bloc/steam/steam_bloc.dart';
import '../features/backlog/data/datasources/local/backlog_local_data_source_impl.dart';
import '../features/backlog/data/repositories/backlog_repository_impl.dart';
import '../features/backlog/domain/usecases/get_backlog.dart';
import '../features/backlog/domain/usecases/start_playing.dart';
import '../features/backlog/presentation/pages/backlog/bloc/backlog/backlog_bloc.dart';
import '../features/collection/data/datasources/local/collection_local_data_source_impl.dart';
import '../features/collection/data/repositories/collection_repository_impl.dart';
import '../features/collection/domain/usecases/get_collection_summary.dart';
import '../features/collection/domain/usecases/get_continue_game.dart';
import '../features/collection/domain/usecases/get_games.dart';
import '../features/collection/presentation/pages/collection/bloc/collection/collection_bloc.dart';
import '../features/game/data/datasources/local/game_local_data_source_impl.dart';
import '../features/game/data/repositories/game_repository_impl.dart';
import '../features/game/domain/usecases/delete_game.dart';
import '../features/navigation/presentation/bloc/navbar_cubit.dart';
import '../features/profile/data/datasources/local/profile_local_data_source_impl.dart';
import '../features/profile/data/repositories/profile_repository_impl.dart';
import '../features/profile/domain/usecases/export_collection_csv.dart';
import '../features/profile/domain/usecases/get_profile.dart';
import '../features/profile/domain/usecases/set_backlog_reminder.dart';
import '../features/profile/domain/usecases/update_profile_name.dart';
import '../features/profile/domain/usecases/update_weekly_target.dart';
import '../features/profile/presentation/pages/profile/bloc/profile/profile_bloc.dart';
import '../features/splash/presentation/bloc/splash_screen_cubit.dart';
import '../features/statistics/data/datasources/local/statistics_local_data_source_impl.dart';
import '../features/statistics/data/repositories/statistics_repository_impl.dart';
import '../features/statistics/domain/usecases/get_statistics.dart';
import '../features/statistics/presentation/pages/statistics/bloc/statistics/statistics_bloc.dart';

class AppProviders {
  final providers = [
    BlocProvider<ThemeCubit>(create: (context) => ThemeCubit()..loadTheme()),
    BlocProvider<NavbarCubit>(create: (context) => NavbarCubit()),
    BlocProvider<SplashScreenCubit>(create: (context) => SplashScreenCubit()),
    BlocProvider<TextFieldCubit>(create: (context) => TextFieldCubit()),
    BlocProvider<CollectionBloc>(
      create: (context) {
        final collectionRepository = CollectionRepositoryImpl(
          collectionLocalDataSource: CollectionLocalDataSourceImpl(),
        );
        final gameRepository = GameRepositoryImpl(
          gameLocalDataSource: GameLocalDataSourceImpl(),
        );
        return CollectionBloc(
          getGames: GetGames(collectionRepository: collectionRepository),
          getCollectionSummary: GetCollectionSummary(
            collectionRepository: collectionRepository,
          ),
          getContinueGame: GetContinueGame(
            collectionRepository: collectionRepository,
          ),
          deleteGame: DeleteGame(gameRepository: gameRepository),
          changes: DatabaseManager.instance.changes,
        );
      },
    ),
    BlocProvider<BacklogBloc>(
      create: (context) {
        final backlogRepository = BacklogRepositoryImpl(
          backlogLocalDataSource: BacklogLocalDataSourceImpl(),
        );
        return BacklogBloc(
          getBacklog: GetBacklog(backlogRepository: backlogRepository),
          startPlaying: StartPlaying(backlogRepository: backlogRepository),
          changes: DatabaseManager.instance.changes,
        );
      },
    ),
    BlocProvider<StatisticsBloc>(
      create: (context) {
        final statisticsRepository = StatisticsRepositoryImpl(
          statisticsLocalDataSource: StatisticsLocalDataSourceImpl(),
        );
        return StatisticsBloc(
          getStatistics: GetStatistics(
            statisticsRepository: statisticsRepository,
          ),
          changes: DatabaseManager.instance.changes,
        );
      },
    ),
    BlocProvider<ProfileBloc>(
      create: (context) {
        final profileRepository = ProfileRepositoryImpl(
          profileLocalDataSource: ProfileLocalDataSourceImpl(),
        );
        return ProfileBloc(
          getProfile: GetProfile(profileRepository: profileRepository),
          updateProfileName: UpdateProfileName(
            profileRepository: profileRepository,
          ),
          updateWeeklyTarget: UpdateWeeklyTarget(
            profileRepository: profileRepository,
          ),
          setBacklogReminder: SetBacklogReminder(
            profileRepository: profileRepository,
          ),
          exportCollectionCsv: ExportCollectionCsv(
            profileRepository: profileRepository,
          ),
          changes: DatabaseManager.instance.changes,
        );
      },
    ),
    BlocProvider<GameDetailBloc>(
      create: (context) {
        final gameRepository = GameRepositoryImpl(
          gameLocalDataSource: GameLocalDataSourceImpl(),
        );
        return GameDetailBloc(
          getGame: GetGame(gameRepository: gameRepository),
          getPlaySessions: GetPlaySessions(gameRepository: gameRepository),
          updateGameStatus: UpdateGameStatus(gameRepository: gameRepository),
          saveRating: SaveRating(gameRepository: gameRepository),
          logPlaySession: LogPlaySession(gameRepository: gameRepository),
          deletePlaySession: DeletePlaySession(gameRepository: gameRepository),
          deleteGame: DeleteGame(gameRepository: gameRepository),
          changes: DatabaseManager.instance.changes,
        );
      },
    ),
    BlocProvider<GameFormBloc>(
      create: (context) {
        final gameRepository = GameRepositoryImpl(
          gameLocalDataSource: GameLocalDataSourceImpl(),
        );
        return GameFormBloc(
          getGame: GetGame(gameRepository: gameRepository),
          addGame: AddGame(gameRepository: gameRepository),
          updateGame: UpdateGame(gameRepository: gameRepository),
          coverStorage: CoverStorageServiceImpl(),
        );
      },
    ),
    BlocProvider<SteamBloc>(
      create: (context) {
        final steamRepository = SteamRepositoryImpl(
          steamRemoteDataSource: SteamRemoteDataSourceImpl(),
          steamLocalDataSource: SteamLocalDataSourceImpl(),
        );
        return SteamBloc(
          getSteamStatus: GetSteamStatus(steamRepository: steamRepository),
          saveSteamCredentials: SaveSteamCredentials(
            steamRepository: steamRepository,
          ),
          clearSteamCredentials: ClearSteamCredentials(
            steamRepository: steamRepository,
          ),
          importSteamGames: ImportSteamGames(steamRepository: steamRepository),
        );
      },
    ),
    BlocProvider<BackupBloc>(
      create: (context) {
        final backupRepository = BackupRepositoryImpl(
          backupRemoteDataSource: BackupRemoteDataSourceImpl(),
          backupLocalDataSource: BackupLocalDataSourceImpl(),
        );
        return BackupBloc(
          getBackupStatus: GetBackupStatus(backupRepository: backupRepository),
          signInBackup: SignInBackup(backupRepository: backupRepository),
          registerBackup: RegisterBackup(backupRepository: backupRepository),
          signOutBackup: SignOutBackup(backupRepository: backupRepository),
          backupData: BackupData(backupRepository: backupRepository),
          restoreData: RestoreData(backupRepository: backupRepository),
        );
      },
    ),
  ];
}
