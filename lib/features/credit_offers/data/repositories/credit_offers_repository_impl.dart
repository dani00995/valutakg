import 'package:valutakg/features/credit_offers/data/datasources/credit_offers_remote_data_source.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/repositories/credit_offers_repository.dart';

class CreditOffersRepositoryImpl implements CreditOffersRepository {
  const CreditOffersRepositoryImpl(this._remoteDataSource);

  final CreditOffersRemoteDataSource _remoteDataSource;

  @override
  Future<CreditOffersSnapshot> getCreditOffers() async {
    final response = await _remoteDataSource.getCreditOffers();
    return response.toDomain();
  }
}
