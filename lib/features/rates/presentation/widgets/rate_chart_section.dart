import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_chart_cubit.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_chart_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RateChartSection extends StatelessWidget {
  const RateChartSection({super.key});

  static const _availableCurrencies = [
    'usd',
    'eur',
    'rub',
    'kzt',
    'cny',
    'gbp',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RateChartCubit, RateChartState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        if (snapshot == null) {
          return RatesMessageCard(
            message: state.errorMessage ?? context.l10n.loadingChart,
            isLoading: state.isLoading,
          );
        }

        return RateChartLoadedView(
          snapshot: snapshot,
          availableCurrencyCodes: _availableCurrencies,
          selectedCurrencyCode: state.selectedCurrencyCode,
          isLoading: state.isLoading,
          errorMessage: state.errorMessage,
          onCurrencySelected: context.read<RateChartCubit>().loadChart,
        );
      },
    );
  }
}
