import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';

class CreditOfferLogo extends StatelessWidget {
  const CreditOfferLogo({
    required this.bankTitle,
    required this.logoUrl,
    super.key,
  });

  final String bankTitle;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 42,
        height: 42,
        child: _LogoContent(bankTitle: bankTitle, logoUrl: logoUrl),
      ),
    );
  }
}

class _LogoContent extends StatelessWidget {
  const _LogoContent({required this.bankTitle, required this.logoUrl});

  final String bankTitle;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    final url = logoUrl;
    if (url == null || url.isEmpty) {
      return _LogoFallback(bankTitle: bankTitle);
    }

    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _LogoFallback(bankTitle: bankTitle),
    );
  }
}

class _LogoFallback extends StatelessWidget {
  const _LogoFallback({required this.bankTitle});

  final String bankTitle;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.accent.withValues(alpha: 0.14),
      child: Center(
        child: Text(
          bankTitle.characters.first.toUpperCase(),
          style: const TextStyle(
            color: AppTheme.accent,
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
