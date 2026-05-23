class RatesFailure implements Exception {
  const RatesFailure(this.message);

  final String message;

  @override
  String toString() => message;
}
