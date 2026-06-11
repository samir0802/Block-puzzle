import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection_container.dart';
import 'core/themes/app_theme.dart';
import 'features/ads/presentation/cubit/ad_cubit.dart';
import 'features/game/data/repositories/game_repository.dart';
import 'features/game/presentation/cubit/game_cubit.dart';
import 'features/game/presentation/screens/game_screen.dart';
import 'features/onboarding/presentation/screens/onboarding_screen.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/settings/presentation/screens/settings_screen.dart';
import 'features/shop/presentation/cubit/shop_cubit.dart';
import 'features/shop/presentation/screens/shop_screen.dart';
import 'services/ad_service.dart';
import 'services/purchase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try { await Firebase.initializeApp(); } catch (error) { debugPrint('Firebase not configured yet: $error'); }
  await configureDependencies();
  await sl<AdService>().initialize();
  await sl<PurchaseService>().initialize();
  runApp(const BlockPuzzleManiaApp());
}

class BlockPuzzleManiaApp extends StatelessWidget {
  const BlockPuzzleManiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<GameCubit>(create: (_) => sl<GameCubit>()..load()),
        BlocProvider<SettingsCubit>(create: (_) => sl<SettingsCubit>()),
        BlocProvider<ShopCubit>(create: (_) => sl<ShopCubit>()),
        BlocProvider<AdCubit>(create: (_) => sl<AdCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) => FutureBuilder<int>(
          future: sl<GameRepository>().loadHighScore(),
          builder: (context, snapshot) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Block Puzzle Mania',
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settings.themeMode,
            initialRoute: OnboardingScreen.routeName,
            routes: <String, WidgetBuilder>{
              OnboardingScreen.routeName: (_) => OnboardingScreen(highScore: snapshot.data ?? 0),
              GameScreen.routeName: (_) => const GameScreen(),
              ShopScreen.routeName: (_) => const ShopScreen(),
              SettingsScreen.routeName: (_) => const SettingsScreen(),
            },
          ),
        ),
      ),
    );
  }
}
