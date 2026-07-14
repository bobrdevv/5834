import '../app_core/models/game_state.dart';

abstract interface class SaveRepository {
  Future<GameState> load();
  Future<void> save(GameState state);
  Future<void> clear();
  Future<GameState> reset();
}
