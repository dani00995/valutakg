import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/credit_offers/presentation/pages/credit_offers_page.dart';
import 'package:valutakg/features/crypto_market/domain/entities/market_snapshot.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/home_header.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/home_navigation.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/market_list.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/portfolio_summary.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/section_title.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/trending_coins.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_section.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_organizations_section.dart';
import 'package:valutakg/features/rates/presentation/pages/statistics_page.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_header_section.dart';
import 'package:valutakg/features/settings/presentation/pages/settings_page.dart';

class CryptoHomePage extends StatefulWidget {
  const CryptoHomePage({
    required this.marketSnapshot,
    required this.themeMode,
    required this.onThemeChanged,
    super.key,
  });

  final MarketSnapshot marketSnapshot;
  final ThemeMode themeMode;
  final ValueChanged<Brightness> onThemeChanged;

  @override
  State<CryptoHomePage> createState() => _CryptoHomePageState();
}

class _CryptoHomePageState extends State<CryptoHomePage> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeHeader(
              title: _title(context),
              themeMode: widget.themeMode,
              onThemeChanged: widget.onThemeChanged,
            ),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  _HomeTab(marketSnapshot: widget.marketSnapshot),
                  const CreditOffersPage(),
                  const StatisticsPage(),
                  const SettingsPage(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }

  String _title(BuildContext context) {
    return switch (_selectedIndex) {
      0 => context.l10n.home,
      1 => context.l10n.credits,
      2 => context.l10n.statistics,
      _ => context.l10n.settings,
    };
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({required this.marketSnapshot});

  final MarketSnapshot marketSnapshot;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        const RatesHeaderSection(),
        const SizedBox(height: 24),
        const RateChartSection(),
        const SizedBox(height: 24),
        const RateOrganizationsSection(),
        const SizedBox(height: 24),
        PortfolioSummary(snapshot: marketSnapshot),
        const SizedBox(height: 24),
        SectionTitle(title: context.l10n.recentlyRisen),
        const SizedBox(height: 12),
        TrendingCoins(coins: marketSnapshot.trendingCoins),
        const SizedBox(height: 24),
        SectionTitle(title: context.l10n.marketWatch),
        const SizedBox(height: 12),
        MarketList(coins: marketSnapshot.marketCoins),
      ],
    );
  }
}
