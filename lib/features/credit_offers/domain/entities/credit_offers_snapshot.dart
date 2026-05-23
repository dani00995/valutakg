import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';

class CreditOffersSnapshot {
  const CreditOffersSnapshot({
    required this.type,
    required this.offers,
    required this.enableCreditForm,
    required this.enableCardForm,
  });

  final String type;
  final List<CreditOffer> offers;
  final bool enableCreditForm;
  final bool enableCardForm;
}
