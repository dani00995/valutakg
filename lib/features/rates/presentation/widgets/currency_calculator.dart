import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/use_cases/calculate_currency_conversion.dart';

enum CalculatorRateType { average, best }

class CurrencyCalculator extends StatefulWidget {
  const CurrencyCalculator({required this.snapshot, super.key});

  final RatesSnapshot snapshot;

  @override
  State<CurrencyCalculator> createState() => _CurrencyCalculatorState();
}

class _CurrencyCalculatorState extends State<CurrencyCalculator> {
  static const _calculateConversion = CalculateCurrencyConversion();

  final _amountController = TextEditingController(text: '100');
  var _fromCode = 'USD';
  var _toCode = 'KGS';
  var _rateType = CalculatorRateType.average;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final rates = _selectedRates();
    final result = _calculateResult(rates);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.calculator, style: textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              context.l10n.calculatorDescription,
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: context.l10n.amount,
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _CurrencyDropdown(
                    label: context.l10n.from,
                    value: _fromCode,
                    currencies: _currencies(),
                    onChanged: (value) => setState(() => _fromCode = value),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  tooltip: context.l10n.swapCurrencies,
                  onPressed: _swapCurrencies,
                  icon: const Icon(Icons.swap_horiz_rounded),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _CurrencyDropdown(
                    label: context.l10n.to,
                    value: _toCode,
                    currencies: _currencies(),
                    onChanged: (value) => setState(() => _toCode = value),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SegmentedButton<CalculatorRateType>(
              segments: [
                ButtonSegment(
                  value: CalculatorRateType.average,
                  label: Text(context.l10n.average),
                ),
                ButtonSegment(
                  value: CalculatorRateType.best,
                  label: Text(context.l10n.best),
                ),
              ],
              selected: {_rateType},
              onSelectionChanged: (selection) {
                setState(() => _rateType = selection.first);
              },
            ),
            const SizedBox(height: 18),
            _ResultPanel(
              result: result,
              fromCode: _fromCode,
              toCode: _toCode,
              amount: _amount(),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _currencies() {
    return [
      'KGS',
      ...widget.snapshot.averageRates.map((rate) => rate.code.toUpperCase()),
    ];
  }

  List<CurrencyRate> _selectedRates() {
    return switch (_rateType) {
      CalculatorRateType.average => widget.snapshot.averageRates,
      CalculatorRateType.best => widget.snapshot.bestRates,
    };
  }

  double? _calculateResult(List<CurrencyRate> rates) {
    final amount = _amount();
    if (amount == null) {
      return null;
    }

    return _calculateConversion(
      amount: amount,
      fromCode: _fromCode,
      toCode: _toCode,
      rates: rates,
    );
  }

  double? _amount() {
    final normalized = _amountController.text.trim().replaceAll(',', '.');
    return double.tryParse(normalized);
  }

  void _swapCurrencies() {
    setState(() {
      final previousFrom = _fromCode;
      _fromCode = _toCode;
      _toCode = previousFrom;
    });
  }
}

class _CurrencyDropdown extends StatelessWidget {
  const _CurrencyDropdown({
    required this.label,
    required this.value,
    required this.currencies,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> currencies;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: currencies
          .map(
            (currency) =>
                DropdownMenuItem(value: currency, child: Text(currency)),
          )
          .toList(growable: false),
      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },
    );
  }
}

class _ResultPanel extends StatelessWidget {
  const _ResultPanel({
    required this.result,
    required this.fromCode,
    required this.toCode,
    required this.amount,
  });

  final double? result;
  final String fromCode;
  final String toCode;
  final double? amount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.result, style: textTheme.labelMedium),
            const SizedBox(height: 6),
            Text(
              _resultText(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.headlineMedium?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _resultText() {
    final parsedAmount = amount;
    final calculatedResult = result;
    if (parsedAmount == null || calculatedResult == null) {
      return '-';
    }

    return '${calculatedResult.toStringAsFixed(_fractionDigits())} $toCode';
  }

  int _fractionDigits() {
    return switch (toCode.toUpperCase()) {
      'KGS' || 'USD' || 'EUR' || 'CNY' || 'GBP' => 2,
      'RUB' => 3,
      'KZT' => 4,
      _ => 2,
    };
  }
}
