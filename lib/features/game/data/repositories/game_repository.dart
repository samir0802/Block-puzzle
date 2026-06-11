import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

class GameRepository {
  GameRepository(this._preferences);
  final SharedPreferences _preferences;

  Future<int> loadHighScore() async => _preferences.getInt(AppConstants.highScoreKey) ?? 0;

  Future<void> saveHighScore(int highScore) async {
    await _preferences.setInt(AppConstants.highScoreKey, highScore);
  }
}
