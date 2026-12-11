import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/backup_snapshot_model.dart';
import '../../models/backup_user_model.dart';
import 'backup_remote_data_source.dart';

class BackupRemoteDataSourceImpl extends BackupRemoteDataSource {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseFirestore get _db => FirebaseFirestore.instance;

  static const int _batchLimit = 400;

  BackupUserModel? _toUser(User? user) {
    if (user == null) return null;
    return BackupUserModel(uid: user.uid, email: user.email ?? '');
  }

  @override
  BackupUserModel? get currentUser => _toUser(_auth.currentUser);

  @override
  Future<BackupUserModel> signIn(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _toUser(cred.user)!;
  }

  @override
  Future<BackupUserModel> register(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _toUser(cred.user)!;
  }

  @override
  Future<void> signOut() => _auth.signOut();

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection('users').doc(uid);

  @override
  Future<void> upload(String uid, BackupSnapshotModel snapshot) async {
    final user = _userDoc(uid);
    await _syncCollection(user.collection('games'), snapshot.gameDocuments());
    await _syncCollection(
      user.collection('sessions'),
      snapshot.sessionDocuments(),
    );
    await user.collection('meta').doc('backup').set({
      'updated_at': DateTime.now().toIso8601String(),
      'game_count': snapshot.games.length,
      'session_count': snapshot.sessions.length,
    });
  }

  Future<void> _syncCollection(
    CollectionReference<Map<String, dynamic>> collection,
    List<Map<String, Object?>> rows,
  ) async {
    final existing = await collection.get();
    final keep = {for (final r in rows) '${r['id']}'};

    final ops = <void Function(WriteBatch)>[
      for (final doc in existing.docs)
        if (!keep.contains(doc.id)) (b) => b.delete(doc.reference),
      for (final row in rows) (b) => b.set(collection.doc('${row['id']}'), row),
    ];
    for (var i = 0; i < ops.length; i += _batchLimit) {
      final batch = _db.batch();
      for (final op in ops.skip(i).take(_batchLimit)) {
        op(batch);
      }
      await batch.commit();
    }
  }

  @override
  Future<BackupSnapshotModel?> download(String uid) async {
    final user = _userDoc(uid);
    final meta = await user.collection('meta').doc('backup').get();
    if (!meta.exists) return null;
    final games = await user.collection('games').get();
    final sessions = await user.collection('sessions').get();
    return BackupSnapshotModel.fromDocuments(
      games: games.docs.map((d) => d.data().cast<String, Object?>()).toList(),
      sessions: sessions.docs
          .map((d) => d.data().cast<String, Object?>())
          .toList(),
    );
  }
}
