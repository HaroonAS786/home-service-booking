import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'booking_calendar_screen.dart';

class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key});

  static const routeName = '/provider-profile';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Provider profile',
      body: PagePadding(
        child: ListView(
          children: [
            LocalCard(
              child: Column(
                children: [
                  Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.cleaning_services_rounded,
                      color: AppTheme.primary,
                      size: 38,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    featuredProvider.businessName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    featuredProvider.tagline,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.muted,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          icon: Icons.star_rounded,
                          value: featuredProvider.rating.toStringAsFixed(1),
                          label: 'Rating',
                          color: AppTheme.amber,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.task_alt_rounded,
                          value: '${featuredProvider.completedJobs}',
                          label: 'Jobs',
                          color: AppTheme.green,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.verified_user_rounded,
                          value: 'Yes',
                          label: 'Verified',
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Business details'),
            const SizedBox(height: 10),
            LocalCard(
              child: Column(
                children: [
                  _DetailRow(icon: Icons.location_on_rounded, label: featuredProvider.serviceArea),
                  const Divider(height: 22),
                  _DetailRow(icon: Icons.public_rounded, label: featuredProvider.country),
                  const Divider(height: 22),
                  _DetailRow(icon: Icons.schedule_rounded, label: featuredProvider.responseTime),
                  const Divider(height: 22),
                  _DetailRow(icon: Icons.shield_rounded, label: featuredProvider.insurance),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, BookingCalendarScreen.routeName),
              icon: const Icon(Icons.calendar_month_rounded),
              label: const Text('Book with provider'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primary),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyLarge)),
      ],
    );
  }
}
