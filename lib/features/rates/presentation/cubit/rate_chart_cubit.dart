import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/features/rates/domain/entities/rate_chart_snapshot.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_chart.dart';

class RateChartState {
  const RateChartState({
    required this.selectedCurrencyCode,
    required this.isLoading,
    this.snapshot,
    this.errorMessage,
  });

  const RateChartState.initial()
    : this(selectedCurrencyCode: 'usd', isLoading: false);

  final String selectedCurrencyCode;
  final bool isLoading;
  final RateChartSnapshot? snapshot;
  final String? errorMessage;

  RateChartState copyWith({
    String? selectedCurrencyCode,
    bool? isLoading,
    RateChartSnapshot? snapshot,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RateChartState(
      selectedCurrencyCode: selectedCurrencyCode ?? this.selectedCurrencyCode,
      isLoading: isLoading ?? this.isLoading,
      snapshot: snapshot ?? this.snapshot,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class RateChartCubit extends Cubit<RateChartState> {
  RateChartCubit(this._getRateChart) : super(const RateChartState.initial());

  final GetRateChart _getRateChart;

  Future<void> loadChart([String currencyCode = 'usd']) async {
    final normalizedCurrency = currencyCode.toLowerCase();
    emit(
      state.copyWith(
        selectedCurrencyCode: normalizedCurrency,
        isLoading: true,
        clearError: true,
      ),
    );

    try {
      final snapshot = await _getRateChart(normalizedCurrency);
      emit(
        RateChartState(
          selectedCurrencyCode: normalizedCurrency,
          isLoading: false,
          snapshot: snapshot,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          selectedCurrencyCode: normalizedCurrency,
          isLoading: false,
          errorMessage: _mapErrorMessage(error),
        ),
      );
    }
  }

  String _mapErrorMessage(Object error) {
    if (error is RatesFailure) {
      return error.message;
    }
    return 'Failed to load rate chart';
  }
}
