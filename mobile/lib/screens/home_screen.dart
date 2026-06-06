import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'notifications_screen.dart';
import 'quote_request_screen.dart';
import 'service_listing_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'HomeServe',
      currentIndex: 0,
      actions: [
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => Navigator.pushNamed(context, NotificationsScreen.routeName),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
      body: PagePadding(
        child: ListView(
          children: [
            Text('What does your home need?', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Book trusted pros across the U.S., U.K., UAE, and more.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 18),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search cleaning, HVAC, plumbing...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: _ActionCard(
                    icon: Icons.calendar_month_rounded,
                    label: 'Book service',
                    color: AppTheme.primary,
                    onTap: () =>
                        Navigator.pushNamed(context, ServiceListingScreen.routeName),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ActionCard(
                    icon: Icons.request_quote_rounded,
                    label: 'Request quote',
                    color: AppTheme.amber,
                    onTap: () =>
                        Navigator.pushNamed(context, QuoteRequestScreen.routeName),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Service categories'),
            const SizedBox(height: 12),
            GridView.builder(
              itemCount: categories.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.02,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return LocalCard(
                  onTap: () =>
                      Navigator.pushNamed(context, ServiceListingScreen.routeName),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconTile(icon: category.icon, color: category.accent),
                      const Spacer(),
                      Text(category.name, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(
                        category.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Popular near you'),
            const SizedBox(height: 12),
            ...services.take(2).map(
                  (service) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ServiceSummary(service: service),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LocalCard(
      onTap: onTap,
      child: Row(
        children: [
          IconTile(icon: icon, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: Theme.of(context).textTheme.titleMedium)),
        ],
      ),
    );
  }
}

class _ServiceSummary extends StatelessWidget {
  const _ServiceSummary({required this.service});

  final dynamic service;

  @override
  Widget build(BuildContext context) {
    return LocalCard(
      onTap: () => Navigator.pushNamed(context, ServiceListingScreen.routeName),
      child: Row(
        children: [
          IconTile(icon: Icons.home_repair_service_rounded, color: service.accent),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(service.name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(
                  '${service.provider} - ${service.location}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
