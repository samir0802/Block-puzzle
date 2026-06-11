import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/ads/presentation/cubit/ad_cubit.dart';
import '../../features/game/data/repositories/game_repository.dart';
import '../../features/game/presentation/cubit/game_cubit.dart';
import '../../features/settings/data/repositories/settings_repository.dart';
import '../../features/settings/presentation/cubit/settings_cubit.dart';
import '../../features/shop/data/repositories/purchase_repository.dart';
import '../../features/shop/presentation/cubit/shop_cubit.dart';
import '../../services/ad_service.dart';
import '../../services/analytics_service.dart';
import '../../services/purchase_service.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  final preferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(preferences);
  sl.registerLazySingleton(() => GameRepository(sl()));
  sl.registerFactory(() => GameCubit(repository: sl()));
  sl.registerLazySingleton(() => SettingsRepository(sl()));
  sl.registerFactory(() => SettingsCubit(sl()));
  sl.registerLazySingleton(PurchaseService.new);
  sl.registerLazySingleton(() => PurchaseRepository(sl()));
  sl.registerFactory(() => ShopCubit(sl()));
  sl.registerLazySingleton(AdService.new);
  sl.registerFactory(() => AdCubit(sl()));
  sl.registerLazySingleton(() => AnalyticsService(analytics: FirebaseAnalytics.instance));
}
