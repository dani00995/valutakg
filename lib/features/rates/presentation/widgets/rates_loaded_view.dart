import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/presentation/widgets/central_bank_rates_strip.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_comparison_table.dart';

class RatesLoadedView extends StatelessWidget {
  const RatesLoadedView({required this.snapshot, super.key});

  final RatesSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.exchangeRates,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _updatedAtText(),
                  maxLines: 1,
                  style: textTheme.labelMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            RatesComparisonTable(
              averageRates: snapshot.averageRates,
              bestRates: snapshot.bestRates,
            ),
            const SizedBox(height: 16),
            CentralBankRatesStrip(rates: snapshot.centralBankRates),
          ],
        ),
      ),
    );
  }

  String _updatedAtText() {
    final updatedAt = snapshot.updatedAt;
    if (updatedAt == null) {
      return '';
    }

    final localTime = updatedAt.toLocal();
    final hour = localTime.hour.toString().padLeft(2, '0');
    final minute = localTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
