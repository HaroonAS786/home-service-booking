import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'booking_tracking_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  static const routeName = '/checkout';

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _paymentMethod = 'Card';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Checkout',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Payment-ready checkout', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Authorize payment now, capture when the service is completed.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 20),
            LocalCard(
              child: Column(
                children: [
                  _LineItem(label: 'Standard Home Cleaning', value: 'USD 89.00'),
                  const Divider(height: 24),
                  _LineItem(label: 'Platform-ready fee', value: 'USD 0.00'),
                  const Divider(height: 24),
                  _LineItem(
                    label: 'Estimated total',
                    value: 'USD 89.00',
                    isStrong: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Card',
                  icon: Icon(Icons.credit_card_rounded),
                  label: Text('Card'),
                ),
                ButtonSegment(
                  value: 'Wallet',
                  icon: Icon(Icons.account_balance_wallet_rounded),
                  label: Text('Wallet'),
                ),
              ],
              selected: {_paymentMethod},
              onSelectionChanged: (values) =>
                  setState(() => _paymentMethod = values.first),
            ),
            const SizedBox(height: 18),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Card number',
                prefixIcon: Icon(Icons.credit_card_rounded),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: const [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'MM/YY'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'CVC'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, BookingTrackingScreen.routeName),
              icon: const Icon(Icons.lock_rounded),
              label: Text('Authorize $_paymentMethod payment'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LineItem extends StatelessWidget {
  const _LineItem({
    required this.label,
    required this.value,
    this.isStrong = false,
  });

  final String label;
  final String value;
  final bool isStrong;

  @override
  Widget build(BuildContext context) {
    final style = isStrong
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    );
  }
}
