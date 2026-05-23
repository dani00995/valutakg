import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/features/rates/data/models/rate_chart_response_dto.dart';

void main() {
  test('parses buy and sell chart points and skips invalid rows', () {
    final dto = RateChartResponseDto.fromJson(
      currencyCode: 'eur',
      json: {
        'data': {
          'buy': [
            [1779373213000, 101.1],
            ['bad', 101.2],
            [1779516012000, '101.0'],
          ],
          'sell': [
            [1779373213000, 102.1],
            [1779516012000, 102],
          ],
        },
      },
    );

    final snapshot = dto.toDomain();

    expect(snapshot.currencyCode, 'EUR');
    expect(snapshot.buy, hasLength(2));
    expect(snapshot.sell, hasLength(2));
    expect(snapshot.buy.first.value, 101.1);
    expect(
      snapshot.buy.first.time,
      DateTime.fromMillisecondsSinceEpoch(1779373213000),
    );
  });
}
