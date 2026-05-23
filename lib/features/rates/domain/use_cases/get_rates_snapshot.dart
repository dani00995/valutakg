import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';

class GetRatesSnapshot {
  const GetRatesSnapshot(this._repository);

  final RatesRepository _repository;

  Future<RatesSnapshot> call() {
    return _repository.getRatesSnapshot();
  }
}
