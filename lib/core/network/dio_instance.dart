import 'package:dio/dio.dart';

import 'api_end_point.dart';

class DioInstance {
  late Dio dio;

  DioInstance({String baseUrl = ApiEndPoint.steamBaseUrl, Dio? client}) {
    dio =
        client ??
        Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 30),
            responseType: ResponseType.json,
          ),
        );
  }

  Future<Response> getRequest({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: Options(headers: {'Accept': 'application/json'}),
    );
  }
}
