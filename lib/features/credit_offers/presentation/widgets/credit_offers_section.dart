import 'package:flutter/material.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/failures/credit_offers_failure.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offers_loaded_view.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offers_message_card.dart';

class CreditOffersSection extends StatefulWidget {
  const CreditOffersSection({required this.getCreditOffers, super.key});

  final GetCreditOffers getCreditOffers;

  @override
  State<CreditOffersSection> createState() => _CreditOffersSectionState();
}

class _CreditOffersSectionState extends State<CreditOffersSection> {
  late Future<CreditOffersSnapshot> _offersFuture;

  @override
  void initState() {
    super.initState();
    _offersFuture = widget.getCreditOffers();
  }

  @override
  void didUpdateWidget(covariant CreditOffersSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.getCreditOffers != widget.getCreditOffers) {
      _offersFuture = widget.getCreditOffers();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CreditOffersSnapshot>(
      future: _offersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const CreditOffersMessageCard(
            message: 'Loading credit offers...',
            isLoading: true,
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return CreditOffersMessageCard(
            message: _errorMessage(snapshot.error),
          );
        }

        return CreditOffersLoadedView(snapshot: snapshot.data!);
      },
    );
  }

  String _errorMessage(Object? error) {
    if (error is CreditOffersFailure) {
      return error.message;
    }
    return 'Failed to load credit offers';
  }
}
