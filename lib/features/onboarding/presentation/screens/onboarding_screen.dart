import 'package:flutter/material.dart';

import '../../../game/presentation/screens/game_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../shop/presentation/screens/shop_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.highScore});
  static const routeName = '/';
  final int highScore;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.extension, size: 96, color: Theme.of(context).colorScheme.primary),
                const SizedBox(height: 16),
                Text('Block Puzzle Mania', style: Theme.of(context).textTheme.headlineLarge, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                Text('High Score: $highScore'),
                const SizedBox(height: 28),
                FilledButton(onPressed: () => Navigator.of(context).pushNamed(GameScreen.routeName), child: const Text('Play')),
                TextButton(onPressed: () => Navigator.of(context).pushNamed(ShopScreen.routeName), child: const Text('Shop')),
                TextButton(onPressed: () => Navigator.of(context).pushNamed(SettingsScreen.routeName), child: const Text('Settings')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
