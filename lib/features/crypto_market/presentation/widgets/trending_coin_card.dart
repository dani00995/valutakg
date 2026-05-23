import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/coin_brand_color.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/coin_avatar.dart';

class TrendingCoinCard extends StatelessWidget {
  const TrendingCoinCard({required this.coin, super.key});

  final CoinInfo coin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isPositive = coin.change > 0;
    final brandColor = coinBrandColor(coin.brand);

    return SizedBox(
      width: 150,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CoinAvatar(symbol: coin.symbol, color: brandColor),
              const Spacer(),
              Text(coin.symbol, style: textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(coin.price, style: textTheme.bodyLarge),
              const SizedBox(height: 8),
              Text(
                '${isPositive ? '+' : ''}${coin.change.toStringAsFixed(2)}%',
                style: textTheme.labelMedium?.copyWith(
                  color: isPositive ? AppTheme.success : AppTheme.danger,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
