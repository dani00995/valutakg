import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RateChartSection extends StatefulWidget {
  const RateChartSection({
    required this.getRateChart,
    this.currencyCode = 'eur',
    super.key,
  });

  final GetRateChart getRateChart;
  final String currencyCode;

  @override
  State<RateChartSection> createState() => _RateChartSectionState();
}

class _RateChartSectionState extends State<RateChartSection> {
  static const _availableCurrencies = [
    'usd',
    'eur',
    'rub',
    'kzt',
    'cny',
    'gbp',
  ];

  late String _selectedCurrencyCode;
  late Future<RateChartSnapshot> _chartFuture;

  @override
  void initState() {
    super.initState();
    _selectedCurrencyCode = widget.currencyCode.toLowerCase();
    _chartFuture = widget.getRateChart(_selectedCurrencyCode);
  }

  @override
  void didUpdateWidget(covariant RateChartSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.getRateChart != widget.getRateChart ||
        oldWidget.currencyCode != widget.currencyCode) {
      _selectedCurrencyCode = widget.currencyCode.toLowerCase();
      _chartFuture = widget.getRateChart(_selectedCurrencyCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<RateChartSnapshot>(
      future: _chartFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const RatesMessageCard(
            message: 'Loading rate chart...',
            isLoading: true,
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return RatesMessageCard(message: _errorMessage(snapshot.error));
        }

        return RateChartLoadedView(
          snapshot: snapshot.data!,
          availableCurrencyCodes: _availableCurrencies,
          selectedCurrencyCode: _selectedCurrencyCode,
          onCurrencySelected: _selectCurrency,
        );
      },
    );
  }

  void _selectCurrency(String currencyCode) {
    final normalizedCurrency = currencyCode.toLowerCase();
    if (normalizedCurrency == _selectedCurrencyCode) {
      return;
    }

    setState(() {
      _selectedCurrencyCode = normalizedCurrency;
      _chartFuture = widget.getRateChart(normalizedCurrency);
    });
  }

  String _errorMessage(Object? error) {
    if (error is RatesFailure) {
      return error.message;
    }
    return 'Failed to load rate chart';
  }
}
