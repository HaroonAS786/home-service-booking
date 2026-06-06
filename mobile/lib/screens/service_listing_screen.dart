import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../models/home_service_models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'service_details_screen.dart';

class ServiceListingScreen extends StatefulWidget {
  const ServiceListingScreen({super.key});

  static const routeName = '/services';

  @override
  State<ServiceListingScreen> createState() => _ServiceListingScreenState();
}

class _ServiceListingScreenState extends State<ServiceListingScreen> {
  String _selectedCategory = 'Cleaning';
  String _selectedRegion = 'All regions';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Services',
      currentIndex: 1,
      body: PagePadding(
        child: ListView(
          children: [
            Text('Browse services', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Compare local providers, prices, reviews, and service coverage.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 18),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Search service or provider',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return ChoiceChip(
                    label: Text(category.name),
                    selected: _selectedCategory == category.name,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category.name),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'All regions', label: Text('All')),
                ButtonSegment(value: 'U.S.', label: Text('U.S.')),
                ButtonSegment(value: 'U.K.', label: Text('U.K.')),
                ButtonSegment(value: 'UAE', label: Text('UAE')),
              ],
              selected: {_selectedRegion},
              onSelectionChanged: (values) =>
                  setState(() => _selectedRegion = values.first),
            ),
            const SizedBox(height: 22),
            ...services.map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _ServiceCard(service: service),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final HomeService service;

  @override
  Widget build(BuildContext context) {
    final price = service.requiresQuote
        ? 'Quote'
        : '${service.currency} ${service.price}';

    return LocalCard(
      onTap: () => Navigator.pushNamed(context, ServiceDetailsScreen.routeName),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: Icons.home_repair_service_rounded, color: service.accent),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        service.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const Icon(Icons.star_rounded, color: AppTheme.amber, size: 18),
                    Text(
                      service.rating.toStringAsFixed(1),
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(service.provider, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MiniPill(
                      icon: Icons.location_on_rounded,
                      label: service.location,
                      color: AppTheme.navy,
                    ),
                    _MiniPill(
                      icon: Icons.schedule_rounded,
                      label: service.duration,
                      color: AppTheme.green,
                    ),
                    _MiniPill(
                      icon: service.requiresQuote
                          ? Icons.request_quote_rounded
                          : Icons.payments_rounded,
                      label: price,
                      color: AppTheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 15),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}
