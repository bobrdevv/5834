import 'package:audioplayers/audioplayers.dart';
import '../app_core/app_constants/app_sounds.dart';

abstract interface class AudioService {
  void setEnabled(bool enabled);
  Future<void> play(String assetPath);
  Future<void> dispose();
}

class AudioServiceImpl implements AudioService {
  final AudioPlayer _player = AudioPlayer();
  bool _enabled = true;

  @override
  void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  @override
  Future<void> play(String assetPath) async {
    if (!_enabled) return;
    final relativePath = assetPath.startsWith(AppSounds.assetPrefix)
        ? assetPath.substring(AppSounds.assetPrefix.length)
        : assetPath;
    try {
      await _player.stop();
      await _player.play(AssetSource(relativePath));
    } catch (_) {}
  }

  @override
  Future<void> dispose() async {
    try {
      await _player.dispose();
    } catch (_) {}
  }
}
