import 'package:valutakg/features/crypto_market/domain/entities/market_snapshot.dart';
import 'package:valutakg/features/crypto_market/domain/repositories/crypto_market_repository.dart';

class GetMarketSnapshot {
  const GetMarketSnapshot(this._repository);

  final CryptoMarketRepository _repository;

  MarketSnapshot call() {
    return _repository.getMarketSnapshot();
  }
}
