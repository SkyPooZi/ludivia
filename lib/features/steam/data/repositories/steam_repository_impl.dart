import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/connectivity/connectivity_service.dart';
import '../../../../core/connectivity/connectivity_service_impl.dart';
import '../../domain/entities/steam_credentials_entity.dart';
import '../../domain/entities/steam_import_result_entity.dart';
import '../../domain/entities/steam_status_entity.dart';
import '../../domain/repositories/steam_repository.dart';
import '../datasources/local/steam_local_data_source.dart';
import '../datasources/remote/steam_remote_data_source.dart';
import '../models/steam_credentials_model.dart';
import '../models/steam_game_model.dart';
import '../models/steam_import_result_model.dart';

class SteamRepositoryImpl extends SteamRepository {
  final SteamRemoteDataSource steamRemoteDataSource;
  final SteamLocalDataSource steamLocalDataSource;
  final ConnectivityService _connectivity;

  SteamRepositoryImpl({
    required this.steamRemoteDataSource,
    required this.steamLocalDataSource,
    ConnectivityService? connectivity,
  }) : _connectivity = connectivity ?? ConnectivityServiceImpl();

  static final RegExp _steamId64 = RegExp(r'^\d{17}$');

  static String normalizeId(String input) {
    var value = input.trim();
    final match = RegExp(r'steamcommunity\.com/(?:id|profiles)/([^/?#\s]+)')
        .firstMatch(value);
    if (match != null) value = match.group(1)!;
    return value;
  }

  @override
  Future<Either<NetworkException, SteamStatusEntity>> getStatus() async {
    try {
      final SteamCredentialsModel? model = steamLocalDataSource
          .getCredentials();
      return Right(
        SteamStatusEntity(
          credentials: model?.toEntity(),
          lastImportAt: steamLocalDataSource.getLastImportAt(),
        ),
      );
    } catch (e) {
      return Left(NetworkException(message: 'Gagal membaca akun Steam: $e'));
    }
  }

  @override
  Future<Either<NetworkException, Unit>> saveCredentials(
    SteamCredentialsEntity credentials,
  ) async {
    try {
      await steamLocalDataSource.saveCredentials(
        SteamCredentialsModel(
          steamId: normalizeId(credentials.steamId),
          apiKey: credentials.apiKey.trim(),
        ),
      );
      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal menyimpan akun Steam: $e'));
    }
  }

  @override
  Future<Either<NetworkException, Unit>> clearCredentials() async {
    try {
      await steamLocalDataSource.clearCredentials();
      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memutuskan akun Steam: $e'));
    }
  }

  @override
  Future<Either<NetworkException, SteamImportResultEntity>>
  importGames() async {
    final credentials = steamLocalDataSource.getCredentials();
    if (credentials == null) {
      return Left(
        NetworkException(message: 'Simpan SteamID dan API key dulu.'),
      );
    }
    if (!await _connectivity.isOnline) {
      return Left(NetworkException(message: 'Tidak ada koneksi internet.'));
    }

    try {
      var steamId = credentials.steamId;
      if (!_steamId64.hasMatch(steamId)) {
        steamId = await steamRemoteDataSource.resolveVanity(
          apiKey: credentials.apiKey,
          vanity: steamId,
        );
        await steamLocalDataSource.saveCredentials(
          credentials.copyWith(steamId: steamId),
        );
      }
      final List<SteamGameModel> games = await steamRemoteDataSource
          .getOwnedGames(apiKey: credentials.apiKey, steamId: steamId);
      final SteamImportResultModel model = await steamLocalDataSource
          .upsertGames(games);
      await steamLocalDataSource.setLastImportAt(model.importedAt);
      final SteamImportResultEntity entity = model.toEntity();
      return Right(entity);
    } on DioException catch (e) {
      return Left(NetworkException.fromDioError(e));
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal menyimpan hasil impor: $e'));
    }
  }
}
