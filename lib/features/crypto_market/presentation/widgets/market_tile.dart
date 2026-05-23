import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/coin_brand_color.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/coin_avatar.dart';

class MarketTile extends StatelessWidget {
  const MarketTile({required this.coin, super.key});

  final CoinInfo coin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isPositive = coin.change > 0;
    final brandColor = coinBrandColor(coin.brand);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CoinAvatar(symbol: coin.symbol, color: brandColor),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(coin.symbol, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(coin.name, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(coin.price, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${isPositive ? '+' : ''}${coin.change.toStringAsFixed(1)}%',
                    style: textTheme.labelMedium?.copyWith(
                      color: isPositive ? AppTheme.success : AppTheme.danger,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
