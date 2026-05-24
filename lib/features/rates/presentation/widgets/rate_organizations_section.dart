import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/presentation/cubit/rate_organizations_cubit.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_organizations_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RateOrganizationsSection extends StatelessWidget {
  const RateOrganizationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RateOrganizationsCubit, RateOrganizationsState>(
      builder: (context, state) {
        if (state.organizations.isNotEmpty) {
          return RateOrganizationsLoadedView(
            organizations: state.organizations,
          );
        }

        return RatesMessageCard(
          message: state.errorMessage ?? context.l10n.loadingOrganizationRates,
          isLoading: state.isLoading,
        );
      },
    );
  }
}
