import 'package:dio/dio.dart';

import '../../../../../core/exception/network_exception.dart';
import '../../../../../core/network/api_end_point.dart';
import '../../../../../core/network/dio_instance.dart';
import '../../models/steam_game_model.dart';
import 'steam_remote_data_source.dart';

class SteamRemoteDataSourceImpl extends SteamRemoteDataSource {
  final DioInstance dioInstance;

  SteamRemoteDataSourceImpl({DioInstance? dioInstance})
    : dioInstance = dioInstance ?? DioInstance();

  @override
  Future<String> resolveVanity({
    required String apiKey,
    required String vanity,
  }) async {
    try {
      final Response response = await dioInstance.getRequest(
        endpoint: ApiEndPoint.steamResolveVanity,
        queryParameters: {'key': apiKey, 'vanityurl': vanity},
      );
      final data = response.data;
      final body = data is Map ? data['response'] : null;
      if (body is Map && body['success'] == 1 && body['steamid'] is String) {
        return body['steamid'] as String;
      }
      throw NetworkException(
        message: 'Vanity URL tidak ditemukan. Coba pakai SteamID64.',
      );
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }

  @override
  Future<List<SteamGameModel>> getOwnedGames({
    required String apiKey,
    required String steamId,
  }) async {
    try {
      final Response response = await dioInstance.getRequest(
        endpoint: ApiEndPoint.steamOwnedGames,
        queryParameters: {
          'key': apiKey,
          'steamid': steamId,
          'include_appinfo': 1,
          'include_played_free_games': 1,
          'format': 'json',
        },
      );
      final data = response.data;
      final body = data is Map ? data['response'] : null;
      if (body is! Map || body['games'] is! List) {
        if (body is Map && body['game_count'] == 0) return const [];
        throw NetworkException(
          message:
              'Steam tidak mengembalikan daftar game. Pastikan "Game details" di '
              'profil Steam kamu berstatus Public dan SteamID benar.',
        );
      }
      return SteamGameModel.fromJsonList(body['games'] as List);
    } on DioException catch (e) {
      throw NetworkException.fromDioError(e);
    }
  }
}
