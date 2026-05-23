import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/repositories/credit_offers_repository.dart';

class GetCreditOffers {
  const GetCreditOffers(this._repository, {this.limit = 8});

  final CreditOffersRepository _repository;
  final int limit;

  Future<CreditOffersSnapshot> call() async {
    final snapshot = await _repository.getCreditOffers();
    final sortedOffers = [...snapshot.offers]..sort(_compareOffers);

    return CreditOffersSnapshot(
      type: snapshot.type,
      offers: sortedOffers.take(limit).toList(growable: false),
      enableCreditForm: snapshot.enableCreditForm,
      enableCardForm: snapshot.enableCardForm,
    );
  }

  int _compareOffers(CreditOffer first, CreditOffer second) {
    if (first.isFeatured != second.isFeatured) {
      return first.isFeatured ? -1 : 1;
    }

    final firstRate = first.primaryRate?.rate;
    final secondRate = second.primaryRate?.rate;
    if (firstRate == null || secondRate == null) {
      return firstRate == null ? 1 : -1;
    }

    return firstRate.compareTo(secondRate);
  }
}
