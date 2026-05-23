import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offer_list_card.dart';

class CreditOffersVerticalLoadedView extends StatelessWidget {
  const CreditOffersVerticalLoadedView({required this.snapshot, super.key});

  final CreditOffersSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.credits,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleLarge,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              context.l10n.countOffers(snapshot.offers.length),
              style: textTheme.labelMedium,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...snapshot.offers.map(
          (offer) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CreditOfferListCard(offer: offer),
          ),
        ),
      ],
    );
  }
}
