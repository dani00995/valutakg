import 'package:flutter/material.dart';
import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/trending_coin_card.dart';

class TrendingCoins extends StatelessWidget {
  const TrendingCoins({required this.coins, super.key});

  final List<CoinInfo> coins;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: coins.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          return TrendingCoinCard(coin: coins[index]);
        },
      ),
    );
  }
}
