import 'package:flutter/material.dart';
import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';
import 'package:valutakg/features/crypto_market/presentation/widgets/market_tile.dart';

class MarketList extends StatelessWidget {
  const MarketList({required this.coins, super.key});

  final List<CoinInfo> coins;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: coins.map((coin) => MarketTile(coin: coin)).toList(),
    );
  }
}
