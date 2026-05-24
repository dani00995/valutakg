import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/credit_offers/presentation/cubit/credit_offers_cubit.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offers_message_card.dart';
import 'package:valutakg/features/credit_offers/presentation/widgets/credit_offers_vertical_loaded_view.dart';

class CreditOffersPage extends StatelessWidget {
  const CreditOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreditOffersCubit, CreditOffersState>(
      builder: (context, state) {
        final snapshot = state.snapshot;
        if (snapshot != null) {
          return CreditOffersVerticalLoadedView(snapshot: snapshot);
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            CreditOffersMessageCard(
              message: state.errorMessage ?? context.l10n.loadingCreditOffers,
              isLoading: state.isLoading,
            ),
          ],
        );
      },
    );
  }
}
