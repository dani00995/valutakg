import 'package:valutakg/features/rates/data/datasources/rate_organizations_remote_data_source.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/domain/repositories/rate_organizations_repository.dart';

class RateOrganizationsRepositoryImpl implements RateOrganizationsRepository {
  const RateOrganizationsRepositoryImpl(this._remoteDataSource);

  final RateOrganizationsRemoteDataSource _remoteDataSource;

  @override
  Future<List<RateOrganization>> getOrganizations() async {
    final response = await _remoteDataSource.getOrganizations();
    return response.toDomain();
  }
}
