import 'package:valutakg/features/crypto_market/domain/entities/market_snapshot.dart';

abstract class CryptoMarketRepository {
  MarketSnapshot getMarketSnapshot();
}
