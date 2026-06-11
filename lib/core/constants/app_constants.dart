class AppConstants {
  static const int gridRows = 8;
  static const int gridColumns = 8;
  static const int trayBlockCount = 3;
  static const int pointsPerCell = 10;
  static const int pointsPerClearedRow = 50;
  static const int largeClearBonus = 100;
  static const int largeClearRowThreshold = 4;
  static const int multiplierDurationSeconds = 60;

  static const String highScoreKey = 'high_score';
  static const String soundEnabledKey = 'sound_enabled';
  static const String musicEnabledKey = 'music_enabled';
  static const String themeModeKey = 'theme_mode';

  static const String revenueCatGoogleApiKey = String.fromEnvironment(
    'REVENUECAT_GOOGLE_API_KEY',
    defaultValue: '',
  );
  static const String revenueCatAppleApiKey = String.fromEnvironment(
    'REVENUECAT_APPLE_API_KEY',
    defaultValue: '',
  );

  static const String premiumEntitlement = 'premium';
  static const String removeAdsProductId = 'remove_ads';
  static const String extraLifePackProductId = 'extra_life_pack';
  static const String hintPackProductId = 'hint_pack';

  static const String admobAppIdAndroid = 'ca-app-pub-3940256099942544~3347511713';
  static const String admobAppIdIos = 'ca-app-pub-3940256099942544~1458002511';
}
