import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../services/ad_service.dart';
import 'ad_state.dart';

class AdCubit extends Cubit<AdState> {
  AdCubit(this._adService) : super(const AdState());
  final AdService _adService;

  Future<void> loadRewardedAd() async {
    emit(state.copyWith(status: AdStatus.loading));
    try {
      await _adService.loadRewardedAd();
      emit(state.copyWith(status: AdStatus.ready, message: 'Rewarded ad ready.'));
    } catch (error) {
      emit(state.copyWith(status: AdStatus.failed, message: 'Rewarded ad failed to load: $error'));
    }
  }

  Future<void> showRewardedAd(AdRewardType rewardType) async {
    emit(state.copyWith(status: AdStatus.loading, rewardType: rewardType));
    try {
      final earned = await _adService.showRewardedAd(rewardType);
      emit(state.copyWith(
        status: earned ? AdStatus.rewarded : AdStatus.failed,
        rewardType: rewardType,
        message: earned ? 'Reward earned.' : 'Reward was not earned.',
      ));
    } catch (error) {
      emit(state.copyWith(status: AdStatus.failed, rewardType: rewardType, message: 'Unable to show rewarded ad: $error'));
    }
  }

  Future<void> loadInterstitialAd() async {
    emit(state.copyWith(status: AdStatus.loading));
    try {
      await _adService.loadInterstitialAd();
      emit(state.copyWith(status: AdStatus.ready, message: 'Interstitial ad ready.'));
    } catch (error) {
      emit(state.copyWith(status: AdStatus.failed, message: 'Interstitial ad failed to load: $error'));
    }
  }

  Future<void> showInterstitialAd() async {
    try {
      await _adService.showInterstitialAd();
      emit(state.copyWith(status: AdStatus.ready, message: 'Interstitial shown.'));
    } catch (error) {
      emit(state.copyWith(status: AdStatus.failed, message: 'Unable to show interstitial: $error'));
    }
  }
}
