import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'cover_storage_service.dart';

class CoverStorageServiceImpl extends CoverStorageService {
  @override
  Future<String> persist(String sourcePath) async {
    final dir = await getApplicationDocumentsDirectory();
    final coverDir = Directory(p.join(dir.path, 'covers'));
    if (!await coverDir.exists()) await coverDir.create(recursive: true);
    final name =
        '${DateTime.now().millisecondsSinceEpoch}${p.extension(sourcePath)}';
    final target = p.join(coverDir.path, name);
    await File(sourcePath).copy(target);
    return target;
  }
}
