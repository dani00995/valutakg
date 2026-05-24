import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valutakg/app/app_settings_storage.dart';
import 'package:valutakg/app/language_cubit.dart';
import 'package:valutakg/app/valuta_kg_app.dart';
import 'package:valutakg/app/theme_cubit.dart';
import 'package:valutakg/core/di/service_locator.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offer.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_rate.dart';
import 'package:valutakg/features/credit_offers/domain/repositories/credit_offers_repository.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/credit_offers/presentation/cubit/credit_offers_cubit.dart';
import 'package:valutakg/features/crypto_market/data/repositories/mock_crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/repositories/crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/use_cases/get_market_snapshot.dart';
import 'package:valutakg/features/rates/domain/entities/central_bank_rate.dart';
import 'package:valutakg/features/rates/domain/entities/currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/organization_currency_rate.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_point.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_organizations_repository.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_chart_repository.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_organizations.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_chart_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_organizations_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rates_cubit.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await getIt.reset();
    await _configureTestDependencies();
  });

  testWidgets('renders crypto home screen and toggles theme', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const ValutaKgApp());
    await tester.pumpAndSettle();

    expect(find.text('Курсы валют'), findsOneWidget);
    expect(find.text('NBKR'), findsOneWidget);
    expect(find.text('USD график'), findsOneWidget);
    expect(find.textContaining('Обновлено'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const ValueKey('rate-chart-currency-eur')),
    );
    await tester.tap(find.byKey(const ValueKey('rate-chart-currency-eur')));
    await tester.pump();
    await tester.pump();

    expect(find.text('EUR график'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Курсы по банкам'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Курсы по банкам'), findsOneWidget);
    expect(find.text('MBANK'), findsWidgets);

    expect(find.text('Кредиты'), findsOneWidget);
    expect(
      find.text('Агро: Под поручительство или под залог автотранспорта'),
      findsNothing,
    );

    await tester.tap(find.text('Кредиты'));
    await tester.pump();

    expect(find.text('Кредиты'), findsWidgets);
    expect(
      find.text('Агро: Под поручительство или под залог автотранспорта'),
      findsOneWidget,
    );
    expect(find.text('Главная'), findsWidgets);

    await tester.tap(find.text('Главная').last);
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('Портфель'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(find.text('Портфель'), findsOneWidget);

    await tester.tap(find.text('Статистика'));
    await tester.pump();

    expect(find.text('Калькулятор'), findsOneWidget);
    expect(find.text('Результат'), findsOneWidget);

    await tester.tap(find.text('Настройки'));
    await tester.pump();

    expect(find.text('Язык'), findsOneWidget);
    expect(find.text('Оформление'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Language'), findsOneWidget);

    await tester.tap(find.text('Home').last);
    await tester.pump();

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

    await tester.tap(find.byIcon(Icons.dark_mode_rounded));
    await tester.pump();

    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
  });
}

Future<void> _configureTestDependencies() async {
  final preferences = await SharedPreferences.getInstance();

  getIt
    ..registerLazySingleton(() => AppSettingsStorage(preferences))
    ..registerFactory(() => ThemeCubit(getIt<AppSettingsStorage>()))
    ..registerFactory(() => LanguageCubit(getIt<AppSettingsStorage>()))
    ..registerLazySingleton<CryptoMarketRepository>(
      MockCryptoMarketRepository.new,
    )
    ..registerLazySingleton(
      () => GetMarketSnapshot(getIt<CryptoMarketRepository>()),
    )
    ..registerLazySingleton<RatesRepository>(_FakeRatesRepository.new)
    ..registerLazySingleton(() => GetRatesSnapshot(getIt<RatesRepository>()))
    ..registerFactory(() => RatesCubit(getIt<GetRatesSnapshot>()))
    ..registerLazySingleton<RateChartRepository>(_FakeRateChartRepository.new)
    ..registerLazySingleton(() => GetRateChart(getIt<RateChartRepository>()))
    ..registerFactory(() => RateChartCubit(getIt<GetRateChart>()))
    ..registerLazySingleton<RateOrganizationsRepository>(
      _FakeRateOrganizationsRepository.new,
    )
    ..registerLazySingleton(
      () => GetRateOrganizations(getIt<RateOrganizationsRepository>()),
    )
    ..registerFactory(
      () => RateOrganizationsCubit(getIt<GetRateOrganizations>()),
    )
    ..registerLazySingleton<CreditOffersRepository>(
      _FakeCreditOffersRepository.new,
    )
    ..registerLazySingleton(
      () => GetCreditOffers(getIt<CreditOffersRepository>()),
    )
    ..registerFactory(() => CreditOffersCubit(getIt<GetCreditOffers>()));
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

class _FakeRateOrganizationsRepository implements RateOrganizationsRepository {
  @override
  Future<List<RateOrganization>> getOrganizations() async {
    return const [
      RateOrganization(
        id: 5,
        title: 'MBANK',
        url: '/bank/mbank',
        logoUrl: null,
        isHighlighted: true,
        updatedAt: null,
        rates: [
          OrganizationCurrencyRate(code: 'USD', buy: 87.40, sell: 87.80),
          OrganizationCurrencyRate(code: 'EUR', buy: 101.10, sell: 102.10),
        ],
      ),
    ];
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
