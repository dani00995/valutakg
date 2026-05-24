import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/features/credit_offers/domain/entities/credit_offers_snapshot.dart';
import 'package:valutakg/features/credit_offers/domain/failures/credit_offers_failure.dart';
import 'package:valutakg/features/credit_offers/domain/use_cases/get_credit_offers.dart';

class CreditOffersState {
  const CreditOffersState({
    required this.isLoading,
    this.snapshot,
    this.errorMessage,
  });

  const CreditOffersState.initial() : this(isLoading: false);

  final bool isLoading;
  final CreditOffersSnapshot? snapshot;
  final String? errorMessage;

  CreditOffersState copyWith({
    bool? isLoading,
    CreditOffersSnapshot? snapshot,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CreditOffersState(
      isLoading: isLoading ?? this.isLoading,
      snapshot: snapshot ?? this.snapshot,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class CreditOffersCubit extends Cubit<CreditOffersState> {
  CreditOffersCubit(this._getCreditOffers)
    : super(const CreditOffersState.initial());

  final GetCreditOffers _getCreditOffers;

  Future<void> loadOffers() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final snapshot = await _getCreditOffers();
      emit(CreditOffersState(isLoading: false, snapshot: snapshot));
    } catch (error) {
      emit(
        state.copyWith(isLoading: false, errorMessage: _mapErrorMessage(error)),
      );
    }
  }

  String _mapErrorMessage(Object error) {
    if (error is CreditOffersFailure) {
      return error.message;
    }
    return 'Failed to load credit offers';
  }
}
