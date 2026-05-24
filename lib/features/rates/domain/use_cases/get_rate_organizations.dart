import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_organizations_repository.dart';

class GetRateOrganizations {
  const GetRateOrganizations(this._repository);

  final RateOrganizationsRepository _repository;

  Future<List<RateOrganization>> call() {
    return _repository.getOrganizations();
  }
}
