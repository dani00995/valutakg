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
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_chart_repository.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

void main() {
  testWidgets('renders crypto home screen and toggles theme', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ValutaKgApp(
        getRatesSnapshot: GetRatesSnapshot(_FakeRatesRepository()),
        getRateChart: GetRateChart(_FakeRateChartRepository()),
        getCreditOffers: GetCreditOffers(_FakeCreditOffersRepository()),
      ),
    );
    await tester.pump();

    expect(find.text('Exchange rates'), findsOneWidget);
    expect(find.text('NBKR'), findsOneWidget);
    expect(find.text('USD trend'), findsOneWidget);
    expect(find.textContaining('Updated'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('rate-chart-currency-eur')),
    );
    await tester.tap(find.byKey(const ValueKey('rate-chart-currency-eur')));
    await tester.pump();
    await tester.pump();

    expect(find.text('EUR trend'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Credit offers'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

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

class _FakeRateChartRepository implements RateChartRepository {
  @override
  Future<RateChartSnapshot> getRateChart(String currencyCode) async {
    return RateChartSnapshot(
      currencyCode: currencyCode.toUpperCase(),
      buy: [
        RateChartPoint(
          time: DateTime.fromMillisecondsSinceEpoch(1779373213000),
          value: 101.1,
        ),
        RateChartPoint(
          time: DateTime.fromMillisecondsSinceEpoch(1779516012000),
          value: 101,
        ),
      ],
      sell: [
        RateChartPoint(
          time: DateTime.fromMillisecondsSinceEpoch(1779373213000),
          value: 102.1,
        ),
        RateChartPoint(
          time: DateTime.fromMillisecondsSinceEpoch(1779516012000),
          value: 102,
        ),
      ],
    );
  }
}
