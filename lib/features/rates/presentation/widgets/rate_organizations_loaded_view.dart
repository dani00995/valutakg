import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/presentation/widgets/rate_organization_card.dart';

class RateOrganizationsLoadedView extends StatelessWidget {
  const RateOrganizationsLoadedView({required this.organizations, super.key});

  final List<RateOrganization> organizations;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Курсы по банкам', style: textTheme.titleLarge),
        const SizedBox(height: 12),
        ...organizations.map(
          (organization) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: RateOrganizationCard(organization: organization),
          ),
        ),
      ],
    );
  }
}
