import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/app/valuta_kg_app.dart';
import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

void main() {
  testWidgets('renders crypto home screen and toggles theme', (tester) async {
    await tester.pumpWidget(
      ValutaKgApp(getRatesSnapshot: GetRatesSnapshot(_FakeRatesRepository())),
    );
    await tester.pump();

    expect(find.text('Exchange rates'), findsOneWidget);
    expect(find.text('NBKR'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Portfolio'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -450));
    await tester.pump();

    expect(find.text('Recently Risen'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -300));
    await tester.pump();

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
