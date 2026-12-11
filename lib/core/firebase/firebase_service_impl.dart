import 'package:firebase_core/firebase_core.dart' show Firebase;
import 'package:flutter/foundation.dart';

import 'firebase_service.dart';

class FirebaseServiceImpl extends FirebaseService {
  FirebaseServiceImpl._();

  static final FirebaseServiceImpl instance = FirebaseServiceImpl._();

  bool _ready = false;

  @override
  bool get isReady => _ready;

  @override
  Future<void> init() async {
    try {
      await Firebase.initializeApp();
      _ready = true;
    } catch (e) {
      _ready = false;
      debugPrint('Firebase belum dikonfigurasi, fitur cloud dinonaktifkan: $e');
    }
  }
}
