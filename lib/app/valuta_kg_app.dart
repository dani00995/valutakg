import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:valutakg/app/language_cubit.dart';
import 'package:valutakg/app/theme_cubit.dart';
import 'package:valutakg/core/di/service_locator.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/core/theme/app_theme.dart';
import 'package:valutakg/features/credit_offers/presentation/cubit/credit_offers_cubit.dart';
import 'package:valutakg/features/crypto_market/domain/use_cases/get_market_snapshot.dart';
import 'package:valutakg/features/crypto_market/presentation/pages/crypto_home_page.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_chart_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_organizations_cubit.dart';
import 'package:valutakg/features/rates/presentation/cubit/rates_cubit.dart';

class ValutaKgApp extends StatelessWidget {
  const ValutaKgApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        BlocProvider(create: (_) => getIt<LanguageCubit>()),
        BlocProvider(create: (_) => getIt<RatesCubit>()..loadRates()),
        BlocProvider(create: (_) => getIt<RateChartCubit>()..loadChart()),
        BlocProvider(
          create: (_) => getIt<RateOrganizationsCubit>()..loadOrganizations(),
        ),
        BlocProvider(create: (_) => getIt<CreditOffersCubit>()..loadOffers()),
      ],
      child: BlocBuilder<LanguageCubit, AppLanguage>(
        builder: (context, language) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: AppLocalizations(language).appTitle,
                locale: Locale(language.code),
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                ],
                theme: AppTheme.light(),
                darkTheme: AppTheme.dark(),
                themeMode: themeMode,
                home: CryptoHomePage(
                  marketSnapshot: getIt<GetMarketSnapshot>()(),
                  themeMode: themeMode,
                  onThemeChanged: context.read<ThemeCubit>().toggleTheme,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
