import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'repositories/save_repository.dart';
import 'repositories/save_repository_impl.dart';
import 'services/audio_service.dart';
import 'services/avatar_service.dart';

final di = GetIt.instance;

Future<void> setupDi() async {
  await Hive.initFlutter();
  di.registerLazySingleton<SaveRepository>(() => SaveRepositoryImpl());
  di.registerLazySingleton<AudioService>(() => AudioServiceImpl());
  di.registerLazySingleton<AvatarService>(() => AvatarServiceImpl());
}
