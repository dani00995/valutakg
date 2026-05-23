import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/features/credit_offers/data/models/credit_widget_response_dto.dart';

void main() {
  test(
    'parses credit widget response with nullable rates and featured flags',
    () {
      final dto = CreditWidgetResponseDto.fromJson({
        'success': true,
        'type': 'credit',
        'options': {'enable_credit_form': true, 'enable_card_form': false},
        'data': [
          {
            'id': 31,
            'title': 'Онлайн',
            'min_rate': 'от 25,00%',
            'max_period': 'до 3 лет',
            'organization': {
              'title': 'MBANK',
              'logo': 'https://i.banks.kg/5908/mbank500.jpg',
            },
            'featured_positions': {'mainpage': true, 'list': false},
            'currencies': [
              {'code': 'KGS'},
            ],
            'types': [
              {'title': 'Онлайн кредиты'},
            ],
            'rates': [
              {
                'period': 36,
                'rate': '25.00',
                'effective_rate': '29.30',
                'amount_from': null,
                'amount_to': 500000,
                'currency_title': 'Кыргызский сом',
              },
            ],
            'is_islamic': false,
          },
        ],
      });

      final snapshot = dto.toDomain();
      final offer = snapshot.offers.single;

      expect(snapshot.type, 'credit');
      expect(snapshot.enableCreditForm, isTrue);
      expect(snapshot.enableCardForm, isFalse);
      expect(offer.bankTitle, 'MBANK');
      expect(offer.isFeatured, isTrue);
      expect(offer.currencyCodes, ['KGS']);
      expect(offer.primaryRate?.rate, 25);
      expect(offer.primaryRate?.amountFrom, isNull);
      expect(offer.primaryRate?.amountTo, 500000);
    },
  );
}
