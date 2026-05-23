import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/app/valuta_kg_app.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_rate.dart';
import 'package:valutakg/features/credit_offers/domain/repositories/credit_offers_repository.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

void main() {
  testWidgets('renders crypto home screen and toggles theme', (tester) async {
    await tester.pumpWidget(
      ValutaKgApp(
        getRatesSnapshot: GetRatesSnapshot(_FakeRatesRepository()),
        getCreditOffers: GetCreditOffers(_FakeCreditOffersRepository()),
      ),
    );
    await tester.pump();

    expect(find.text('Exchange rates'), findsOneWidget);
    expect(find.text('NBKR'), findsOneWidget);
    expect(find.text('Credit offers'), findsOneWidget);
    expect(
      find.text('Агро: Под поручительство или под залог автотранспорта'),
      findsOneWidget,
    );
    expect(find.text('Home'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Portfolio'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Portfolio'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Recently Risen'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Recently Risen'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Market Watch'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Market Watch'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.light_mode_rounded));
    await tester.pump();

    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
  });
}

class _FakeRatesRepository implements RatesRepository {
  @override
  Future<RatesSnapshot> getRatesSnapshot() async {
    return RatesSnapshot(
      updatedAt: DateTime.utc(2026, 5, 22, 10),
      averageRates: const [CurrencyRate(code: 'USD', buy: 87.33, sell: 87.80)],
      bestRates: const [CurrencyRate(code: 'USD', buy: 87.40, sell: 87.80)],
      centralBankRates: const [CentralBankRate(code: 'USD', value: 87.45)],
    );
  }
}

class _FakeCreditOffersRepository implements CreditOffersRepository {
  @override
  Future<CreditOffersSnapshot> getCreditOffers() async {
    return const CreditOffersSnapshot(
      type: 'credit',
      enableCreditForm: true,
      enableCardForm: false,
      offers: [
        CreditOffer(
          id: 31,
          title: 'Агро: Под поручительство или под залог автотранспорта',
          bankTitle: 'MBANK',
          bankLogoUrl: null,
          minRateLabel: 'от 25,00%',
          maxPeriodLabel: 'до 3 лет',
          currencyCodes: ['KGS'],
          typeTitles: ['Онлайн кредиты'],
          rates: [
            CreditRate(
              currencyTitle: 'Kyrgyz som',
              rate: 25,
              effectiveRate: 29.3,
              periodMonths: 36,
              amountFrom: null,
              amountTo: 500000,
            ),
          ],
          isIslamic: false,
          isFeatured: true,
        ),
      ],
    );
  }
}
