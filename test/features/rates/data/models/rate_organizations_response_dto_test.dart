import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/features/rates/data/models/rate_organizations_response_dto.dart';

void main() {
  test('parses organization rates response', () {
    final response = RateOrganizationsResponseDto.fromJson({
      'data': [
        {
          'id': 5,
          'title': 'MBANK',
          'url': '/bank/mbank',
          'logo': 'https://i.banks.kg/5908/mbank500.jpg',
          'highlight': true,
          'created_at': '2026-05-22 09:10:17',
          'rates': {
            'type': 'regular',
            'buy_usd': '87.40',
            'sell_usd': '87.80',
            'buy_eur': '101.10',
            'sell_eur': '102.10',
            'buy_rub': '1.210',
            'sell_rub': '1.240',
          },
        },
      ],
    });

    final organizations = response.toDomain();

    expect(organizations, hasLength(1));
    expect(organizations.first.id, 5);
    expect(organizations.first.title, 'MBANK');
    expect(organizations.first.isHighlighted, isTrue);
    expect(organizations.first.rates, hasLength(3));
    expect(organizations.first.rates.first.code, 'USD');
    expect(organizations.first.rates.first.buy, 87.40);
    expect(organizations.first.rates.first.sell, 87.80);
  });
}
