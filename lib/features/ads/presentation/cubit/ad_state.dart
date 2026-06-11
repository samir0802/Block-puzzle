import 'package:equatable/equatable.dart';

import '../../../../services/ad_service.dart';

enum AdStatus { initial, loading, ready, failed, rewarded }

class AdState extends Equatable {
  const AdState({this.status = AdStatus.initial, this.rewardType, this.message});
  final AdStatus status;
  final AdRewardType? rewardType;
  final String? message;

  AdState copyWith({AdStatus? status, AdRewardType? rewardType, String? message}) => AdState(
        status: status ?? this.status,
        rewardType: rewardType ?? this.rewardType,
        message: message,
      );

  @override
  List<Object?> get props => <Object?>[status, rewardType, message];
}
