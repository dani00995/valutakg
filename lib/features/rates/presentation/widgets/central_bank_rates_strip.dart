import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';

class CentralBankRatesStrip extends StatelessWidget {
  const CentralBankRatesStrip({required this.rates, super.key});

  final List<CentralBankRate> rates;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('NBKR', style: textTheme.labelMedium),
        const SizedBox(height: 8),
        SizedBox(
          height: 82,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: rates.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              return _CentralBankRateChip(rate: rates[index]);
            },
          ),
        ),
      ],
    );
  }
}

class _CentralBankRateChip extends StatelessWidget {
  const _CentralBankRateChip({required this.rate});

  final CentralBankRate rate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        width: 92,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(rate.code, style: textTheme.labelMedium),
              const SizedBox(height: 4),
              Text(
                _formatRate(rate.value),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatRate(double? value) {
    if (value == null) {
      return '-';
    }
    return value.toStringAsFixed(value < 10 ? 4 : 2);
  }
}
