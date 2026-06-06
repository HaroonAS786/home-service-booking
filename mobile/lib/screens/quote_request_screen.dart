import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'booking_tracking_screen.dart';

class QuoteRequestScreen extends StatefulWidget {
  const QuoteRequestScreen({super.key});

  static const routeName = '/quote-request';

  @override
  State<QuoteRequestScreen> createState() => _QuoteRequestScreenState();
}

class _QuoteRequestScreenState extends State<QuoteRequestScreen> {
  String _category = 'Cleaning';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Request quote',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Tell us about the job', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Use quotes for larger, custom, emergency, or inspection-based jobs.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _category,
              decoration: const InputDecoration(
                labelText: 'Service category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: categories
                  .map((category) => DropdownMenuItem(
                        value: category.name,
                        child: Text(category.name),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _category = value);
                }
              },
            ),
            const SizedBox(height: 14),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Service address',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 14),
            const TextField(
              minLines: 5,
              maxLines: 7,
              decoration: InputDecoration(
                labelText: 'Describe the work',
                hintText: 'Size, urgency, photos, materials, and preferred timing',
                prefixIcon: Icon(Icons.description_outlined),
              ),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.photo_camera_rounded),
              label: const Text('Attach photos-ready'),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, BookingTrackingScreen.routeName),
              icon: const Icon(Icons.send_rounded),
              label: const Text('Send quote request'),
            ),
          ],
        ),
      ),
    );
  }
}
