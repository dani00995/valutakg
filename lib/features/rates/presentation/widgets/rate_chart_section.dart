import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RateChartSection extends StatefulWidget {
  const RateChartSection({
    required this.getRateChart,
    this.currencyCode = 'usd',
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
  RateChartSnapshot? _snapshot;
  String? _errorMessage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _selectedCurrencyCode = widget.currencyCode.toLowerCase();
    _loadChart(_selectedCurrencyCode);
  }

  @override
  void didUpdateWidget(covariant RateChartSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.getRateChart != widget.getRateChart ||
        oldWidget.currencyCode != widget.currencyCode) {
      _selectedCurrencyCode = widget.currencyCode.toLowerCase();
      _loadChart(_selectedCurrencyCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    if (snapshot == null) {
      return RatesMessageCard(
        message: _errorMessage ?? 'Loading rate chart...',
        isLoading: _isLoading,
      );
    }

    return RateChartLoadedView(
      snapshot: snapshot,
      availableCurrencyCodes: _availableCurrencies,
      selectedCurrencyCode: _selectedCurrencyCode,
      isLoading: _isLoading,
      errorMessage: _errorMessage,
      onCurrencySelected: _selectCurrency,
    );
  }

  void _selectCurrency(String currencyCode) {
    final normalizedCurrency = currencyCode.toLowerCase();
    if (normalizedCurrency == _selectedCurrencyCode) {
      return;
    }

    _selectedCurrencyCode = normalizedCurrency;
    _loadChart(normalizedCurrency);
  }

  Future<void> _loadChart(String currencyCode) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final nextSnapshot = await widget.getRateChart(currencyCode);
      if (!mounted) {
        return;
      }
      setState(() {
        _snapshot = nextSnapshot;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _errorMessage = _mapErrorMessage(error);
        _isLoading = false;
      });
    }
  }

  String _mapErrorMessage(Object? error) {
    if (error is RatesFailure) {
      return error.message;
    }
    return 'Failed to load rate chart';
  }
}
