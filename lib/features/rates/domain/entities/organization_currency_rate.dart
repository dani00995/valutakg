class OrganizationCurrencyRate {
  const OrganizationCurrencyRate({
    required this.code,
    required this.buy,
    required this.sell,
  });

  final String code;
  final double? buy;
  final double? sell;
}
