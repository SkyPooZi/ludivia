import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../../core/connectivity/connectivity_service.dart';
import '../../../../core/connectivity/connectivity_service_impl.dart';
import '../../../../core/firebase/firebase_service.dart';
import '../../../../core/firebase/firebase_service_impl.dart';
import '../../domain/entities/backup_result_entity.dart';
import '../../domain/entities/backup_status_entity.dart';
import '../../domain/entities/backup_user_entity.dart';
import '../../domain/repositories/backup_repository.dart';
import '../datasources/local/backup_local_data_source.dart';
import '../datasources/remote/backup_remote_data_source.dart';
import '../models/backup_result_model.dart';
import '../models/backup_snapshot_model.dart';
import '../models/backup_user_model.dart';

class BackupRepositoryImpl extends BackupRepository {
  final BackupRemoteDataSource backupRemoteDataSource;
  final BackupLocalDataSource backupLocalDataSource;
  final ConnectivityService _connectivity;
  final FirebaseService _firebase;

  BackupRepositoryImpl({
    required this.backupRemoteDataSource,
    required this.backupLocalDataSource,
    ConnectivityService? connectivity,
    FirebaseService? firebaseService,
  }) : _connectivity = connectivity ?? ConnectivityServiceImpl(),
       _firebase = firebaseService ?? FirebaseServiceImpl.instance;

  static const Duration _timeout = Duration(seconds: 40);

  bool get _isAvailable => _firebase.isReady;

  static String authMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau kata sandi salah.';
      case 'user-disabled':
        return 'Akun ini dinonaktifkan.';
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Silakan masuk.';
      case 'weak-password':
        return 'Kata sandi terlalu lemah (minimal 6 karakter).';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi beberapa saat.';
      case 'network-request-failed':
        return 'Koneksi internet bermasalah.';
      case 'operation-not-allowed':
        return 'Login email/sandi belum diaktifkan di Firebase Console.';
      default:
        return 'Autentikasi gagal ($code).';
    }
  }

  Future<Either<NetworkException, T>> _guarded<T>(
    Future<T> Function() action,
  ) async {
    if (!_isAvailable) {
      return Left(
        NetworkException(
          message: 'Firebase belum dikonfigurasi. Jalankan "flutterfire configure" dulu.',
        ),
      );
    }
    try {
      return Right(await action());
    } on FirebaseAuthException catch (e) {
      return Left(NetworkException(message: authMessage(e.code)));
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        return Left(
          NetworkException(
            message: 'Akses Firestore ditolak. Periksa Security Rules di Firebase Console.',
          ),
        );
      }
      return Left(NetworkException(message: 'Firestore error (${e.code}).'));
    } on BackupNotFoundException {
      return Left(
        NetworkException(message: 'Belum ada cadangan untuk akun ini.'),
      );
    } on TimeoutException {
      return Left(
        NetworkException(message: 'Koneksi terlalu lama, coba lagi.'),
      );
    } catch (e) {
      return Left(NetworkException(message: 'Operasi gagal: $e'));
    }
  }

  @override
  Future<Either<NetworkException, BackupStatusEntity>> getStatus() async {
    try {
      final BackupUserModel? user = _isAvailable
          ? backupRemoteDataSource.currentUser
          : null;
      return Right(
        BackupStatusEntity(
          available: _isAvailable,
          user: user?.toEntity(),
          lastBackupAt: backupLocalDataSource.getLastBackupAt(),
        ),
      );
    } catch (e) {
      return Left(NetworkException(message: 'Gagal membaca status akun: $e'));
    }
  }

  @override
  Future<Either<NetworkException, BackupUserEntity>> signIn(
    String email,
    String password,
  ) => _guarded(() async {
    final BackupUserModel model = await backupRemoteDataSource.signIn(
      email.trim(),
      password,
    );
    return model.toEntity();
  });

  @override
  Future<Either<NetworkException, BackupUserEntity>> register(
    String email,
    String password,
  ) => _guarded(() async {
    final BackupUserModel model = await backupRemoteDataSource.register(
      email.trim(),
      password,
    );
    return model.toEntity();
  });

  @override
  Future<Either<NetworkException, Unit>> signOut() => _guarded(() async {
    await backupRemoteDataSource.signOut();
    return unit;
  });

  @override
  Future<Either<NetworkException, BackupResultEntity>> backup() async {
    final user = _isAvailable ? backupRemoteDataSource.currentUser : null;
    if (_isAvailable && user == null) {
      return Left(
        NetworkException(message: 'Masuk dulu untuk mencadangkan data.'),
      );
    }
    if (_isAvailable && !await _connectivity.isOnline) {
      return Left(NetworkException(message: 'Tidak ada koneksi internet.'));
    }
    return _guarded(() async {
      final BackupSnapshotModel snapshot = await backupLocalDataSource
          .exportAll();
      await backupRemoteDataSource
          .upload(user!.uid, snapshot)
          .timeout(_timeout);
      final now = DateTime.now();
      await backupLocalDataSource.setLastBackupAt(now);
      final BackupResultModel model = BackupResultModel(
        gameCount: snapshot.games.length,
        sessionCount: snapshot.sessions.length,
        at: now,
      );
      return model.toEntity();
    });
  }

  @override
  Future<Either<NetworkException, BackupResultEntity>> restore() async {
    final user = _isAvailable ? backupRemoteDataSource.currentUser : null;
    if (_isAvailable && user == null) {
      return Left(
        NetworkException(message: 'Masuk dulu untuk memulihkan data.'),
      );
    }
    if (_isAvailable && !await _connectivity.isOnline) {
      return Left(NetworkException(message: 'Tidak ada koneksi internet.'));
    }
    return _guarded(() async {
      final BackupSnapshotModel? snapshot = await backupRemoteDataSource
          .download(user!.uid)
          .timeout(_timeout);
      if (snapshot == null) {
        throw const BackupNotFoundException();
      }
      await backupLocalDataSource.replaceAll(snapshot);
      final BackupResultModel model = BackupResultModel(
        gameCount: snapshot.games.length,
        sessionCount: snapshot.sessions.length,
        at: DateTime.now(),
      );
      return model.toEntity();
    });
  }
}

class BackupNotFoundException implements Exception {
  const BackupNotFoundException();
}
