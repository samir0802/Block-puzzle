import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(
          children: <Widget>[
            SwitchListTile(value: state.soundEnabled, onChanged: context.read<SettingsCubit>().toggleSound, title: const Text('Sound effects')),
            SwitchListTile(value: state.musicEnabled, onChanged: context.read<SettingsCubit>().toggleMusic, title: const Text('Music')),
            ListTile(
              title: const Text('Theme'),
              trailing: DropdownButton<ThemeMode>(
                value: state.themeMode,
                onChanged: (mode) { if (mode != null) context.read<SettingsCubit>().setThemeMode(mode); },
                items: const <DropdownMenuItem<ThemeMode>>[
                  DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                  DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                  DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                ],
              ),
            ),
            ListTile(title: Text('High score: ${state.highScore}'), trailing: TextButton(onPressed: () => context.read<SettingsCubit>().resetHighScore(), child: const Text('Reset'))),
          ],
        ),
      ),
    );
  }
}
