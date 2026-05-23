import 'package:flutter/material.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offer_card.dart';

class CreditOffersLoadedView extends StatelessWidget {
  const CreditOffersLoadedView({required this.snapshot, super.key});

  final CreditOffersSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    if (snapshot.offers.isEmpty) {
      return const SizedBox.shrink();
    }

    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Credit offers', style: textTheme.titleLarge),
            const Spacer(),
            Text(
              '${snapshot.offers.length} picks',
              style: textTheme.labelMedium,
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 246,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.offers.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              return CreditOfferCard(offer: snapshot.offers[index]);
            },
          ),
        ),
      ],
    );
  }
}
