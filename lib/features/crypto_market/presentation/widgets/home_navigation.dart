import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';

class HomeNavigation extends StatelessWidget {
  const HomeNavigation({
    required this.selectedIndex,
    required this.onDestinationSelected,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.home_outlined),
          selectedIcon: const Icon(Icons.home_rounded),
          label: context.l10n.home,
        ),
        NavigationDestination(
          icon: const Icon(Icons.credit_card_outlined),
          selectedIcon: const Icon(Icons.credit_card_rounded),
          label: context.l10n.credits,
        ),
        NavigationDestination(
          icon: const Icon(Icons.pie_chart_outline_rounded),
          label: context.l10n.statistics,
        ),
        NavigationDestination(
          icon: const Icon(Icons.settings_outlined),
          label: context.l10n.settings,
        ),
      ],
    );
  }
}
