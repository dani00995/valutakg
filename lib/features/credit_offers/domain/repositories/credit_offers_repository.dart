import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';

abstract class CreditOffersRepository {
  Future<CreditOffersSnapshot> getCreditOffers();
}
