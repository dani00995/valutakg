import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';

abstract class RateOrganizationsRepository {
  Future<List<RateOrganization>> getOrganizations();
}
