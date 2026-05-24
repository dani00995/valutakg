import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offer_logo.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offer_meta_row.dart';

class CreditOfferCard extends StatelessWidget {
  const CreditOfferCard({required this.offer, super.key});

  final CreditOffer offer;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 266,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CreditOfferLogo(
                    bankTitle: offer.bankTitle,
                    logoUrl: offer.bankLogoUrl,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      offer.bankTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium,
                    ),
                  ),
                  if (offer.isFeatured) const _FeaturedBadge(),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                offer.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              CreditOfferMetaRow(
                rate: offer.minRateLabel ?? _rateLabel(context),
                period: offer.maxPeriodLabel ?? _periodLabel(context),
              ),
              const Spacer(),
              Text(
                _subtitle(context),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _rateLabel(BuildContext context) {
    final rate = offer.primaryRate?.rate;
    if (rate == null) {
      return context.l10n.rateOnRequest;
    }
    return context.l10n.fromRateValue(rate.toStringAsFixed(2));
  }

  String _periodLabel(BuildContext context) {
    final period = offer.primaryRate?.periodMonths;
    if (period == null) {
      return context.l10n.flexibleTerm;
    }
    return context.l10n.upToMonthsValue(period);
  }

  String _subtitle(BuildContext context) {
    final currencies = offer.currencyCodes.take(3).join(', ');
    final type = offer.typeTitles.isEmpty ? null : offer.typeTitles.first;

    if (currencies.isEmpty && type == null) {
      return offer.isIslamic
          ? context.l10n.islamicFinance
          : context.l10n.bankCreditProduct;
    }
    if (type == null) {
      return currencies;
    }
    if (currencies.isEmpty) {
      return type;
    }
    return '$type · $currencies';
  }
}

class _FeaturedBadge extends StatelessWidget {
  const _FeaturedBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Text(
          'Top',
          style: TextStyle(
            color: AppTheme.accent,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
