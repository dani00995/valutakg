import 'package:flutter/material.dart';
import 'package:valutakg/core/localization/app_localizations.dart';
import 'package:valutakg/features/rates/domain/entities/rate_organization.dart';
import 'package:valutakg/features/rates/presentation/widgets/organization_rate_row.dart';

class RateOrganizationCard extends StatelessWidget {
  const RateOrganizationCard({required this.organization, super.key});

  final RateOrganization organization;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: organization.isHighlighted
              ? colorScheme.primary.withValues(alpha: 0.35)
              : colorScheme.outlineVariant.withValues(alpha: 0.28),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                _OrganizationLogo(url: organization.logoUrl),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        organization.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _updatedAtText(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                if (organization.isHighlighted) const _FeaturedBadge(),
              ],
            ),
            const SizedBox(height: 12),
            const _CardHeader(),
            const SizedBox(height: 4),
            ...organization.rates.map(OrganizationRateRow.new),
          ],
        ),
      ),
    );
  }

  String _updatedAtText(BuildContext context) {
    final updatedAt = organization.updatedAt;
    if (updatedAt == null) {
      return context.l10n.updateTimeUnavailable;
    }

    final localTime = updatedAt.toLocal();
    final day = localTime.day.toString().padLeft(2, '0');
    final month = localTime.month.toString().padLeft(2, '0');
    final hour = localTime.hour.toString().padLeft(2, '0');
    final minute = localTime.minute.toString().padLeft(2, '0');
    return '$day.$month $hour:$minute';
  }
}

class _OrganizationLogo extends StatelessWidget {
  const _OrganizationLogo({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.08),
        ),
        child: SizedBox(
          width: 44,
          height: 44,
          child: url == null
              ? Icon(Icons.account_balance_rounded, color: colorScheme.primary)
              : Image.network(
                  url!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.account_balance_rounded,
                    color: colorScheme.primary,
                  ),
                ),
        ),
      ),
    );
  }
}

class _FeaturedBadge extends StatelessWidget {
  const _FeaturedBadge();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          'Top',
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: colorScheme.primary),
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;

    return Row(
      children: [
        const SizedBox(width: 54),
        Expanded(child: _HeaderText(context.l10n.buy, style: style)),
        Expanded(child: _HeaderText(context.l10n.sell, style: style)),
      ],
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText(this.text, {required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: style,
    );
  }
}
