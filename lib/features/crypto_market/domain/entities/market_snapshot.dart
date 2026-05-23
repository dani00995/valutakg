import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';

class MarketSnapshot {
  const MarketSnapshot({
    required this.portfolioValue,
    required this.portfolioChange,
    required this.trendingCoins,
    required this.marketCoins,
  });

  final String portfolioValue;
  final double portfolioChange;
  final List<CoinInfo> trendingCoins;
  final List<CoinInfo> marketCoins;
}
