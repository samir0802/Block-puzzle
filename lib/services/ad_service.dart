import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

enum AdRewardType { extraLife, hint, scoreMultiplier }

class AdService {
  RewardedAd? _rewardedAd;
  InterstitialAd? _interstitialAd;

  String get bannerUnitId => Platform.isIOS ? 'ca-app-pub-3940256099942544/2934735716' : 'ca-app-pub-3940256099942544/6300978111';
  String get rewardedUnitId => Platform.isIOS ? 'ca-app-pub-3940256099942544/1712485313' : 'ca-app-pub-3940256099942544/5224354917';
  String get interstitialUnitId => Platform.isIOS ? 'ca-app-pub-3940256099942544/4411468910' : 'ca-app-pub-3940256099942544/1033173712';

  Future<void> initialize() async {
    if (kIsWeb) return;
    try { await MobileAds.instance.initialize(); } catch (_) {}
  }

  BannerAd createBannerAd() => BannerAd(
        adUnitId: bannerUnitId,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: const BannerAdListener(),
      )..load();

  Future<void> loadRewardedAd() async {
    if (kIsWeb) return;
    await RewardedAd.load(
      adUnitId: rewardedUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(onAdLoaded: (ad) => _rewardedAd = ad, onAdFailedToLoad: (_) => _rewardedAd = null),
    );
  }

  Future<bool> showRewardedAd(AdRewardType rewardType) async {
    final ad = _rewardedAd;
    if (ad == null) return false;
    var earned = false;
    await ad.show(onUserEarnedReward: (_, __) => earned = true);
    _rewardedAd = null;
    await loadRewardedAd();
    return earned;
  }

  Future<void> loadInterstitialAd() async {
    if (kIsWeb) return;
    await InterstitialAd.load(
      adUnitId: interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(onAdLoaded: (ad) => _interstitialAd = ad, onAdFailedToLoad: (_) => _interstitialAd = null),
    );
  }

  Future<void> showInterstitialAd() async {
    final ad = _interstitialAd;
    if (ad == null) return;
    await ad.show();
    _interstitialAd = null;
    await loadInterstitialAd();
  }
}
