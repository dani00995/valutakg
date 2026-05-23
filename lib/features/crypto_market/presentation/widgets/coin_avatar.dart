import 'package:flutter/material.dart';

class CoinAvatar extends StatelessWidget {
  const CoinAvatar({required this.symbol, required this.color, super.key});

  final String symbol;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(15),
      ),
      child: SizedBox(
        width: 42,
        height: 42,
        child: Center(
          child: Text(
            symbol.characters.first,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
