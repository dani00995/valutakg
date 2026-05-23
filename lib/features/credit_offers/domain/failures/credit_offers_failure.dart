class CreditOffersFailure implements Exception {
  const CreditOffersFailure(this.message);

  final String message;

  @override
  String toString() => message;
}
