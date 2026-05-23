import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/presentation/cubit/rates_cubit.dart';
import 'package:valutakg/features/rates/presentation/widgets/currency_calculator.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RatesCubit, RatesState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        if (snapshot != null) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [CurrencyCalculator(snapshot: snapshot)],
          );
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            RatesMessageCard(
              message: state.errorMessage ?? context.l10n.loadingCalculatorData,
              isLoading: state.isLoading,
            ),
          ],
        );
      },
    );
  }
}
