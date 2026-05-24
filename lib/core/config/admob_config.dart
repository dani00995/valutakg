import 'package:flutter/foundation.dart';

enum AdBannerPlacement { top, center, bottom }

class AdMobConfig {
  const AdMobConfig._();

  static const bannerAdsTopName = 'banner_ads_top';
  static const bannerAdsTopAdUnitId = 'ca-app-pub-7639317750573889/3317538068';

  static const bannerAdsCenterName = 'Banner_ads_center';
  static const bannerAdsCenterAdUnitId =
      'ca-app-pub-7639317750573889/1206078727';

  static const bannerAsdBottomName = 'Banner_asd_bottom';
  static const bannerAsdBottomAdUnitId =
      'ca-app-pub-7639317750573889/4701636454';

  static String? adUnitId({
    required AdBannerPlacement placement,
    required TargetPlatform platform,
  }) {
    if (platform != TargetPlatform.android && platform != TargetPlatform.iOS) {
      return null;
    }

    return switch (placement) {
      AdBannerPlacement.top => bannerAdsTopAdUnitId,
      AdBannerPlacement.center => bannerAdsCenterAdUnitId,
      AdBannerPlacement.bottom => bannerAsdBottomAdUnitId,
    };
  }

  static String placementName(AdBannerPlacement placement) {
    return switch (placement) {
      AdBannerPlacement.top => bannerAdsTopName,
      AdBannerPlacement.center => bannerAdsCenterName,
      AdBannerPlacement.bottom => bannerAsdBottomName,
    };
  }
}

extension AdBannerPlacementX on AdBannerPlacement {
  String get placementName {
    return AdMobConfig.placementName(this);
  }

  String? adUnitId(TargetPlatform platform) {
    return AdMobConfig.adUnitId(placement: this, platform: platform);
  }
}
