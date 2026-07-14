import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';

sealed class AvatarPickResult {
  const AvatarPickResult();
}

class AvatarPicked extends AvatarPickResult {
  const AvatarPicked(this.path);
  final String path;
}

class AvatarPermissionDenied extends AvatarPickResult {
  const AvatarPermissionDenied();
}

class AvatarCancelled extends AvatarPickResult {
  const AvatarCancelled();
}

abstract interface class AvatarService {
  Future<AvatarPickResult> pickAvatar({required bool fromCamera, String? previousPath});
  Future<void> openSystemSettings();
}

class AvatarServiceImpl implements AvatarService {
  final ImagePicker _picker = ImagePicker();
  final Uuid _uuid = const Uuid();

  @override
  Future<AvatarPickResult> pickAvatar({required bool fromCamera, String? previousPath}) async {
    try {
      if (fromCamera) {
        final status = await Permission.camera.request();
        if (!status.isGranted) return const AvatarPermissionDenied();
      }
      final picked = await _picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 600,
        maxHeight: 600,
        imageQuality: 85,
      );
      if (picked == null) return const AvatarCancelled();
      final dir = await getApplicationDocumentsDirectory();
      final newPath = '${dir.path}/avatar_${_uuid.v4()}.jpg';
      await File(picked.path).copy(newPath);
      if (previousPath != null) {
        final old = File(previousPath);
        if (await old.exists()) await old.delete();
      }
      return AvatarPicked(newPath);
    } catch (_) {
      return const AvatarCancelled();
    }
  }

  @override
  Future<void> openSystemSettings() async {
    try {
      await openAppSettings();
    } catch (_) {}
  }
}
