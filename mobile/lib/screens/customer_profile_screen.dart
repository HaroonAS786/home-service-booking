import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';

class CustomerProfileScreen extends StatefulWidget {
  const CustomerProfileScreen({super.key});

  static const routeName = '/customer-profile';

  @override
  State<CustomerProfileScreen> createState() => _CustomerProfileScreenState();
}

class _CustomerProfileScreenState extends State<CustomerProfileScreen> {
  bool _smsUpdates = true;
  bool _emailReceipts = true;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Profile',
      currentIndex: 4,
      body: PagePadding(
        child: ListView(
          children: [
            LocalCard(
              child: Row(
                children: [
                  Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        'J',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Jordan Taylor',
                            style: Theme.of(context).textTheme.titleLarge),
                        Text(
                          'Austin, United States - USD',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit profile',
                    onPressed: () {},
                    icon: const Icon(Icons.edit_rounded),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Saved details'),
            const SizedBox(height: 12),
            _ProfileTile(
              icon: Icons.location_on_rounded,
              color: AppTheme.primary,
              title: 'Default address',
              subtitle: '120 Maple Street, Austin',
            ),
            const SizedBox(height: 12),
            _ProfileTile(
              icon: Icons.payments_rounded,
              color: AppTheme.green,
              title: 'Currency',
              subtitle: 'USD with support for GBP, AED, EUR, and more',
            ),
            const SizedBox(height: 12),
            _ProfileTile(
              icon: Icons.support_agent_rounded,
              color: AppTheme.amber,
              title: 'Preferred contact',
              subtitle: 'SMS booking updates',
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Notification settings'),
            const SizedBox(height: 12),
            _SwitchCard(
              title: 'SMS updates',
              subtitle: 'Booking and provider arrival updates',
              value: _smsUpdates,
              onChanged: (value) => setState(() => _smsUpdates = value),
            ),
            const SizedBox(height: 12),
            _SwitchCard(
              title: 'Email receipts',
              subtitle: 'Payment receipts and completed-service summaries',
              value: _emailReceipts,
              onChanged: (value) => setState(() => _emailReceipts = value),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return LocalCard(
      child: Row(
        children: [
          IconTile(icon: icon, color: color),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchCard extends StatelessWidget {
  const _SwitchCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return LocalCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
