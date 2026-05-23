import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/features/rates/data/models/rates_widget_response_dto.dart';

void main() {
  test('parses string rates and nullable central bank values', () {
    final dto = RatesWidgetResponseDto.fromJson({
      'averageRatesToday': {
        'buy_usd': '87.3347826',
        'sell_usd': '87.8000000',
        'buy_eur': '101.0260870',
        'sell_eur': '102.0260870',
        'buy_rub': '1.20152174',
        'sell_rub': '1.24369565',
        'buy_kzt': '0.16408696',
        'sell_kzt': '0.19726087',
        'buy_cny': '12.450000',
        'sell_cny': '13.200000',
      },
      'bestRatesToday': {
        'buy_usd': '87.400',
        'sell_usd': '87.800',
        'buy_eur': '101.200',
        'sell_eur': '101.800',
        'buy_rub': '1.2100',
        'sell_rub': '1.2300',
        'buy_kzt': '0.1840',
        'sell_kzt': '0.1890',
        'buy_cny': '12.50',
        'sell_cny': '13.00',
      },
      'centralBankRates': {
        'updated_at': '2026-05-22T10:00:15.000000Z',
        'usd': '87.4500',
        'eur': '101.5076',
        'rub': '1.2263',
        'kzt': '0.1859',
        'cny': null,
      },
    });

    final snapshot = dto.toDomain();

    expect(snapshot.averageRates.first.buy, 87.3347826);
    expect(snapshot.bestRates.first.sell, 87.8);
    expect(snapshot.centralBankRates.first.value, 87.45);
    expect(snapshot.centralBankRates.last.value, isNull);
    expect(snapshot.updatedAt, DateTime.utc(2026, 5, 22, 10, 0, 15));
  });
}
