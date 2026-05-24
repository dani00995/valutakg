import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rate_organizations.dart';

class RateOrganizationsState {
  const RateOrganizationsState({
    required this.isLoading,
    required this.organizations,
    this.errorMessage,
  });

  const RateOrganizationsState.initial()
    : this(isLoading: false, organizations: const []);

  final bool isLoading;
  final List<RateOrganization> organizations;
  final String? errorMessage;

  RateOrganizationsState copyWith({
    bool? isLoading,
    List<RateOrganization>? organizations,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RateOrganizationsState(
      isLoading: isLoading ?? this.isLoading,
      organizations: organizations ?? this.organizations,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class RateOrganizationsCubit extends Cubit<RateOrganizationsState> {
  RateOrganizationsCubit(this._getRateOrganizations)
    : super(const RateOrganizationsState.initial());

  final GetRateOrganizations _getRateOrganizations;

  Future<void> loadOrganizations() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final organizations = await _getRateOrganizations();
      emit(
        RateOrganizationsState(isLoading: false, organizations: organizations),
      );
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
    return 'Failed to load organization rates';
  }
}
