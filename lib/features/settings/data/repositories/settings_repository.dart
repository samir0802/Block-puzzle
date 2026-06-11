import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';

class SettingsRepository {
  SettingsRepository(this._preferences);
  final SharedPreferences _preferences;

  bool get soundEnabled => _preferences.getBool(AppConstants.soundEnabledKey) ?? true;
  bool get musicEnabled => _preferences.getBool(AppConstants.musicEnabledKey) ?? true;
  ThemeMode get themeMode => ThemeMode.values[_preferences.getInt(AppConstants.themeModeKey) ?? ThemeMode.system.index];
  int get highScore => _preferences.getInt(AppConstants.highScoreKey) ?? 0;

  Future<void> setSoundEnabled(bool value) => _preferences.setBool(AppConstants.soundEnabledKey, value);
  Future<void> setMusicEnabled(bool value) => _preferences.setBool(AppConstants.musicEnabledKey, value);
  Future<void> setThemeMode(ThemeMode value) => _preferences.setInt(AppConstants.themeModeKey, value.index);
  Future<void> resetHighScore() => _preferences.setInt(AppConstants.highScoreKey, 0);
}
