import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'booking_calendar_screen.dart';
import 'provider_profile_screen.dart';
import 'quote_request_screen.dart';

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({super.key});

  static const routeName = '/service-details';

  @override
  Widget build(BuildContext context) {
    final service = services.first;

    return AppScaffold(
      title: 'Service details',
      body: PagePadding(
        child: ListView(
          children: [
            LocalCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconTile(icon: Icons.cleaning_services_rounded, color: service.accent),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(service.name,
                                style: Theme.of(context).textTheme.titleLarge),
                            Text(
                              '${service.category} - ${service.duration}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Kitchen, bathrooms, floors, dusting, and general tidy-up for homes, apartments, and short-term rentals.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      Chip(label: Text('Supplies included')),
                      Chip(label: Text('Verified provider')),
                      Chip(label: Text('Recurring plans')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Provider'),
            const SizedBox(height: 10),
            LocalCard(
              onTap: () => Navigator.pushNamed(context, ProviderProfileScreen.routeName),
              child: Row(
                children: [
                  const IconTile(icon: Icons.verified_rounded, color: AppTheme.green),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(featuredProvider.businessName,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          '${featuredProvider.rating} stars - ${featuredProvider.completedJobs} jobs',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Price'),
            const SizedBox(height: 10),
            LocalCard(
              child: Row(
                children: [
                  const IconTile(icon: Icons.payments_rounded, color: AppTheme.primary),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Starting at ${service.currency} ${service.price}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, BookingCalendarScreen.routeName),
              icon: const Icon(Icons.calendar_month_rounded),
              label: const Text('Book appointment'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, QuoteRequestScreen.routeName),
              icon: const Icon(Icons.request_quote_rounded),
              label: const Text('Request quote'),
            ),
          ],
        ),
      ),
    );
  }
}
