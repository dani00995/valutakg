import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';

class RatesState {
  const RatesState({required this.isLoading, this.snapshot, this.errorMessage});

  const RatesState.initial() : this(isLoading: false);

  final bool isLoading;
  final RatesSnapshot? snapshot;
  final String? errorMessage;

  RatesState copyWith({
    bool? isLoading,
    RatesSnapshot? snapshot,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RatesState(
      isLoading: isLoading ?? this.isLoading,
      snapshot: snapshot ?? this.snapshot,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class RatesCubit extends Cubit<RatesState> {
  RatesCubit(this._getRatesSnapshot) : super(const RatesState.initial());

  final GetRatesSnapshot _getRatesSnapshot;

  Future<void> loadRates() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final snapshot = await _getRatesSnapshot();
      emit(RatesState(isLoading: false, snapshot: snapshot));
    } catch (error) {
      emit(
        state.copyWith(isLoading: false, errorMessage: _mapErrorMessage(error)),
      );
    }
  }

  String _mapErrorMessage(Object error) {
    if (error is RatesFailure) {
      return error.message;
    }
    return 'Failed to load currency rates';
  }
}
