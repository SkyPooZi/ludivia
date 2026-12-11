import 'dart:io';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import 'model/network_error.dart';

class NetworkException extends Equatable implements Exception {
  late final String message;
  late final int? statusCode;

  NetworkException({required this.message, this.statusCode});

  NetworkException.fromDioError(DioException dioException) {
    statusCode = dioException.response?.statusCode;

    switch (dioException.type) {
      case DioExceptionType.cancel:
        message = 'Permintaan ke server dibatalkan';
        break;

      case DioExceptionType.connectionTimeout:
        message = 'Koneksi ke server terlalu lama';
        break;

      case DioExceptionType.receiveTimeout:
        message = 'Server terlalu lama merespons';
        break;

      case DioExceptionType.sendTimeout:
        message = 'Pengiriman data ke server terlalu lama';
        break;

      case DioExceptionType.transformTimeout:
        message = 'Transform timeout with API server';
        break;

      case DioExceptionType.connectionError:
        if (dioException.error.runtimeType == SocketException) {
          message = 'Periksa koneksi internet kamu';
          break;
        } else {
          message = 'Terjadi kesalahan tak terduga';
          break;
        }

      case DioExceptionType.badCertificate:
        message = 'Bad Certificate';
        break;

      case DioExceptionType.badResponse:
        if (statusCode == 401 || statusCode == 403) {
          message = 'API key Steam ditolak. Periksa kembali API key kamu.';
          break;
        }
        if (statusCode == 429) {
          message = 'Terlalu banyak permintaan, coba lagi nanti.';
          break;
        }
        final data = dioException.response?.data;
        if (data is Map<String, dynamic>) {
          final model = NetworkErrorModel.fromJson(data);
          message =
              model.statusMessage ?? 'Server mengembalikan error ($statusCode)';
        } else {
          message = 'Server mengembalikan error ($statusCode)';
        }
        break;

      case DioExceptionType.unknown:
        message = 'Terjadi kesalahan tak terduga ${dioException.error}';
        break;
    }
  }

  @override
  List<Object?> get props => [message, statusCode];
}
