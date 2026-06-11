import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/settings_repository.dart';

class SettingsState extends Equatable {
  const SettingsState({required this.themeMode, required this.soundEnabled, required this.musicEnabled, required this.highScore});
  final ThemeMode themeMode;
  final bool soundEnabled;
  final bool musicEnabled;
  final int highScore;
  @override
  List<Object?> get props => <Object?>[themeMode, soundEnabled, musicEnabled, highScore];
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repository)
      : super(SettingsState(
          themeMode: _repository.themeMode,
          soundEnabled: _repository.soundEnabled,
          musicEnabled: _repository.musicEnabled,
          highScore: _repository.highScore,
        ));

  final SettingsRepository _repository;

  Future<void> toggleSound(bool value) async {
    await _repository.setSoundEnabled(value);
    emit(SettingsState(themeMode: state.themeMode, soundEnabled: value, musicEnabled: state.musicEnabled, highScore: state.highScore));
  }

  Future<void> toggleMusic(bool value) async {
    await _repository.setMusicEnabled(value);
    emit(SettingsState(themeMode: state.themeMode, soundEnabled: state.soundEnabled, musicEnabled: value, highScore: state.highScore));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _repository.setThemeMode(mode);
    emit(SettingsState(themeMode: mode, soundEnabled: state.soundEnabled, musicEnabled: state.musicEnabled, highScore: state.highScore));
  }

  Future<void> resetHighScore() async {
    await _repository.resetHighScore();
    emit(SettingsState(themeMode: state.themeMode, soundEnabled: state.soundEnabled, musicEnabled: state.musicEnabled, highScore: 0));
  }
}
