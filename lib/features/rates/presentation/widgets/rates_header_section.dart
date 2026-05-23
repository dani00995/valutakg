import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/presentation/cubit/rates_cubit.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RatesHeaderSection extends StatelessWidget {
  const RatesHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RatesCubit, RatesState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        if (snapshot != null) {
          return RatesLoadedView(snapshot: snapshot);
        }

        return RatesMessageCard(
          message: state.errorMessage ?? context.l10n.loadingRates,
          isLoading: state.isLoading,
        );
      },
    );
  }
}
