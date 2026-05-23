import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';
import 'package:valutakg/features/crypto_market/domain/entities/market_snapshot.dart';
import 'package:valutakg/features/crypto_market/domain/repositories/crypto_market_repository.dart';

class MockCryptoMarketRepository implements CryptoMarketRepository {
  @override
  MarketSnapshot getMarketSnapshot() {
    return const MarketSnapshot(
      portfolioValue: r'$53,591.85',
      portfolioChange: 12.8,
      trendingCoins: [
        CoinInfo(
          symbol: 'LTC',
          name: 'Litecoin',
          price: r'$0.94',
          change: 12.49,
          brand: CoinBrand.litecoin,
        ),
        CoinInfo(
          symbol: 'BTC',
          name: 'Bitcoin',
          price: r'$1.43',
          change: 27.46,
          brand: CoinBrand.bitcoin,
        ),
        CoinInfo(
          symbol: 'XMR',
          name: 'Monero',
          price: r'$0.81',
          change: 8.72,
          brand: CoinBrand.monero,
        ),
      ],
      marketCoins: [
        CoinInfo(
          symbol: 'ETH',
          name: 'Ethereum',
          price: r'$1,245.34',
          change: -0.9,
          brand: CoinBrand.ethereum,
        ),
        CoinInfo(
          symbol: 'BTC',
          name: 'Bitcoin',
          price: r'$3,451.12',
          change: 1.4,
          brand: CoinBrand.bitcoin,
        ),
        CoinInfo(
          symbol: 'LTC',
          name: 'Litecoin',
          price: r'$2,125.68',
          change: 1.2,
          brand: CoinBrand.litecoin,
        ),
        CoinInfo(
          symbol: 'XMR',
          name: 'Monero',
          price: r'$120.45',
          change: -0.4,
          brand: CoinBrand.monero,
        ),
      ],
    );
  }
}
