import 'package:flutter/material.dart';
import 'package:valutakg/features/crypto_market/domain/entities/coin_info.dart';

Color coinBrandColor(CoinBrand brand) {
  return switch (brand) {
    CoinBrand.bitcoin => const Color(0xFFF7931A),
    CoinBrand.ethereum => const Color(0xFF627EEA),
    CoinBrand.litecoin => const Color(0xFF5B7CFA),
    CoinBrand.monero => const Color(0xFFFF6B35),
  };
}
