import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/crypto_market/data/repositories/mock_crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/use_cases/get_market_snapshot.dart';
import 'package:valutakg/features/crypto_market/presentation/pages/crypto_home_page.dart';
import 'package:valutakg/features/rates/data/datasources/rates_remote_data_source.dart';
import 'package:valutakg/features/rates/data/repositories/rates_repository_impl.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

class ValutaKgApp extends StatefulWidget {
  const ValutaKgApp({this.getMarketSnapshot, this.getRatesSnapshot, super.key});

  final GetMarketSnapshot? getMarketSnapshot;
  final GetRatesSnapshot? getRatesSnapshot;

  @override
  State<ValutaKgApp> createState() => _ValutaKgAppState();
}

class _ValutaKgAppState extends State<ValutaKgApp> {
  late final GetMarketSnapshot _getMarketSnapshot;
  late final GetRatesSnapshot _getRatesSnapshot;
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
        themeMode: _themeMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}
