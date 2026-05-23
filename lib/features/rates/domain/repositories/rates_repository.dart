import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';

abstract class RatesRepository {
  Future<RatesSnapshot> getRatesSnapshot();
}
