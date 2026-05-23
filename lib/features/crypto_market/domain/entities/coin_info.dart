class CoinInfo {
  const CoinInfo({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.brand,
  });

  final String symbol;
  final String name;
  final String price;
  final double change;
  final CoinBrand brand;
}

enum CoinBrand { bitcoin, ethereum, litecoin, monero }
