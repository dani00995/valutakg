import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valutakg/app/app_settings_storage.dart';
import 'package:valutakg/app/language_cubit.dart';
import 'package:valutakg/app/theme_cubit.dart';
import 'package:valutakg/features/credit_offers/data/datasources/credit_offers_remote_data_source.dart';
import 'package:valutakg/features/credit_offers/data/repositories/credit_offers_repository_impl.dart';
import 'package:valutakg/features/credit_offers/domain/repositories/credit_offers_repository.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';
import 'package:valutakg/features/credit_offers/presentation/cubit/credit_offers_cubit.dart';
import 'package:valutakg/features/crypto_market/data/repositories/mock_crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/repositories/crypto_market_repository.dart';
import 'package:valutakg/features/crypto_market/domain/use_cases/get_market_snapshot.dart';
import 'package:valutakg/features/rates/data/datasources/rate_chart_remote_data_source.dart';
import 'package:valutakg/features/rates/data/datasources/rate_organizations_remote_data_source.dart';
import 'package:valutakg/features/rates/data/datasources/rates_remote_data_source.dart';
import 'package:valutakg/features/rates/data/repositories/rate_chart_repository_impl.dart';
import 'package:valutakg/features/rates/data/repositories/rate_organizations_repository_impl.dart';
import 'package:valutakg/features/rates/data/repositories/rates_repository_impl.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_organizations_repository.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_chart_repository.dart';
import 'package:valutakg/features/rates/domain/repositories/rates_repository.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_organizations.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_chart_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_organizations_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rates_cubit.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (getIt.isRegistered<ThemeCubit>()) {
    return;
  }

  final preferences = await SharedPreferences.getInstance();

  getIt
    ..registerLazySingleton(() => AppSettingsStorage(preferences))
    ..registerFactory(() => ThemeCubit(getIt<AppSettingsStorage>()))
    ..registerFactory(() => LanguageCubit(getIt<AppSettingsStorage>()))
    ..registerLazySingleton(
      () => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 20),
          headers: const {'Accept': 'application/json'},
        ),
      ),
    )
    ..registerLazySingleton<CryptoMarketRepository>(
      MockCryptoMarketRepository.new,
    )
    ..registerLazySingleton(
      () => GetMarketSnapshot(getIt<CryptoMarketRepository>()),
    )
    ..registerLazySingleton(() => RatesRemoteDataSource(getIt<Dio>()))
    ..registerLazySingleton<RatesRepository>(
      () => RatesRepositoryImpl(getIt<RatesRemoteDataSource>()),
    )
    ..registerLazySingleton(() => GetRatesSnapshot(getIt<RatesRepository>()))
    ..registerFactory(() => RatesCubit(getIt<GetRatesSnapshot>()))
    ..registerLazySingleton(() => RateChartRemoteDataSource(getIt<Dio>()))
    ..registerLazySingleton<RateChartRepository>(
      () => RateChartRepositoryImpl(getIt<RateChartRemoteDataSource>()),
    )
    ..registerLazySingleton(() => GetRateChart(getIt<RateChartRepository>()))
    ..registerFactory(() => RateChartCubit(getIt<GetRateChart>()))
    ..registerLazySingleton(
      () => RateOrganizationsRemoteDataSource(getIt<Dio>()),
    )
    ..registerLazySingleton<RateOrganizationsRepository>(
      () => RateOrganizationsRepositoryImpl(
        getIt<RateOrganizationsRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton(
      () => GetRateOrganizations(getIt<RateOrganizationsRepository>()),
    )
    ..registerFactory(
      () => RateOrganizationsCubit(getIt<GetRateOrganizations>()),
    )
    ..registerLazySingleton(() => CreditOffersRemoteDataSource(getIt<Dio>()))
    ..registerLazySingleton<CreditOffersRepository>(
      () => CreditOffersRepositoryImpl(getIt<CreditOffersRemoteDataSource>()),
    )
    ..registerLazySingleton(
      () => GetCreditOffers(getIt<CreditOffersRepository>()),
    )
    ..registerFactory(() => CreditOffersCubit(getIt<GetCreditOffers>()));
}
