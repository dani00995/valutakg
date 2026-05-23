import 'package:flutter/material.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/square_icon_button.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.title,
    required this.themeMode,
    required this.onThemeChanged,
    super.key,
  });

  final String title;
  final ThemeMode themeMode;
  final VoidCallback onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = themeMode == ThemeMode.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        children: [
          SquareIconButton(icon: Icons.menu_rounded, onPressed: () {}),
          const Spacer(),
          Text(title, style: textTheme.titleMedium),
          const Spacer(),
          SquareIconButton(
            icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            onPressed: onThemeChanged,
          ),
        ],
      ),
    );
  }
}
