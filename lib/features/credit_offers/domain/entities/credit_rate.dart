class CreditRate {
  const CreditRate({
    required this.currencyTitle,
    required this.rate,
    required this.effectiveRate,
    required this.periodMonths,
    required this.amountFrom,
    required this.amountTo,
  });

  final String? currencyTitle;
  final double? rate;
  final double? effectiveRate;
  final int? periodMonths;
  final int? amountFrom;
  final int? amountTo;
}
