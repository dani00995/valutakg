import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/credit_offers/data/datasources/credit_offers_remote_data_source.dart';
import 'package:valutakg/features/credit_offers/data/repositories/credit_offers_repository_impl.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/crypto_market/data/repositories/mock_crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/use_cases/get_market_snapshot.dart';
import 'package:valutakg/features/crypto_market/presentation/pages/crypto_home_page.dart';
import 'package:valutakg/features/rates/data/datasources/rate_chart_remote_data_source.dart';
import 'package:valutakg/features/rates/data/datasources/rates_remote_data_source.dart';
import 'package:valutakg/features/rates/data/repositories/rate_chart_repository_impl.dart';
import 'package:valutakg/features/rates/data/repositories/rates_repository_impl.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

class ValutaKgApp extends StatefulWidget {
  const ValutaKgApp({
    this.getMarketSnapshot,
    this.getRatesSnapshot,
    this.getRateChart,
    this.getCreditOffers,
    super.key,
  });

  final GetMarketSnapshot? getMarketSnapshot;
  final GetRatesSnapshot? getRatesSnapshot;
  final GetRateChart? getRateChart;
  final GetCreditOffers? getCreditOffers;

  @override
  State<ValutaKgApp> createState() => _ValutaKgAppState();
}

class _ValutaKgAppState extends State<ValutaKgApp> {
  late final GetMarketSnapshot _getMarketSnapshot;
  late final GetRatesSnapshot _getRatesSnapshot;
  late final GetRateChart _getRateChart;
  late final GetCreditOffers _getCreditOffers;
  ThemeMode _themeMode = ThemeMode.dark;

  @override
  void initState() {
    super.initState();
    _getMarketSnapshot =
        widget.getMarketSnapshot ??
        GetMarketSnapshot(MockCryptoMarketRepository());
    _getRatesSnapshot =
        widget.getRatesSnapshot ??
        GetRatesSnapshot(RatesRepositoryImpl(RatesRemoteDataSource()));
    _getRateChart =
        widget.getRateChart ??
        GetRateChart(RateChartRepositoryImpl(RateChartRemoteDataSource()));
    _getCreditOffers =
        widget.getCreditOffers ??
        GetCreditOffers(
          CreditOffersRepositoryImpl(CreditOffersRemoteDataSource()),
        );
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Valuta KG',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: CryptoHomePage(
        marketSnapshot: _getMarketSnapshot(),
        getRatesSnapshot: _getRatesSnapshot,
        getRateChart: _getRateChart,
        getCreditOffers: _getCreditOffers,
        themeMode: _themeMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}
