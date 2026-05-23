import 'package:flutter/material.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offers_section.dart';
import 'package:valutakg/features/crypto_market/domain/entities/market_snapshot.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/home_header.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/home_navigation.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/market_list.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/portfolio_summary.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/section_title.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/trending_coins.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_section.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_header_section.dart';

class CryptoHomePage extends StatelessWidget {
  const CryptoHomePage({
    required this.marketSnapshot,
    required this.getRatesSnapshot,
    required this.getRateChart,
    required this.getCreditOffers,
    required this.themeMode,
    required this.onThemeChanged,
    super.key,
  });

  final MarketSnapshot marketSnapshot;
  final GetRatesSnapshot getRatesSnapshot;
  final GetRateChart getRateChart;
  final GetCreditOffers getCreditOffers;
  final ThemeMode themeMode;
  final VoidCallback onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeHeader(themeMode: themeMode, onThemeChanged: onThemeChanged),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  RatesHeaderSection(getRatesSnapshot: getRatesSnapshot),
                  const SizedBox(height: 24),
                  RateChartSection(getRateChart: getRateChart),
                  const SizedBox(height: 24),
                  CreditOffersSection(getCreditOffers: getCreditOffers),
                  const SizedBox(height: 24),
                  PortfolioSummary(snapshot: marketSnapshot),
                  const SizedBox(height: 24),
                  const SectionTitle(title: 'Recently Risen'),
                  const SizedBox(height: 12),
                  TrendingCoins(coins: marketSnapshot.trendingCoins),
                  const SizedBox(height: 24),
                  const SectionTitle(title: 'Market Watch'),
                  const SizedBox(height: 12),
                  MarketList(coins: marketSnapshot.marketCoins),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const HomeNavigation(),
    );
  }
}
