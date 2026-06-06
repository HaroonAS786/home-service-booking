import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/app_scaffold.dart';
import 'checkout_screen.dart';

class BookingCalendarScreen extends StatefulWidget {
  const BookingCalendarScreen({super.key});

  static const routeName = '/booking-calendar';

  @override
  State<BookingCalendarScreen> createState() => _BookingCalendarScreenState();
}

class _BookingCalendarScreenState extends State<BookingCalendarScreen> {
  String _selectedDay = bookingDays[1];
  String _selectedTime = '10:00 AM';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Book service',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Choose a time', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Select an available appointment and add service instructions.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Available dates'),
            const SizedBox(height: 12),
            SizedBox(
              height: 72,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: bookingDays.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final day = bookingDays[index];
                  final selected = _selectedDay == day;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => setState(() => _selectedDay = day),
                    child: Container(
                      width: 88,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selected ? AppTheme.primary : AppTheme.line,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          day,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selected ? Colors.white : AppTheme.ink,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Available times'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: bookingTimes.map((time) {
                return ChoiceChip(
                  label: Text(time),
                  selected: _selectedTime == time,
                  onSelected: (_) => setState(() => _selectedTime = time),
                );
              }).toList(),
            ),
            const SizedBox(height: 22),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Service address',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 14),
            const TextField(
              minLines: 3,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Access notes',
                hintText: 'Gate code, pets, parking, supplies, or special instructions',
                prefixIcon: Icon(Icons.notes_rounded),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, CheckoutScreen.routeName),
              icon: const Icon(Icons.credit_card_rounded),
              label: Text('Continue to checkout at $_selectedTime'),
            ),
          ],
        ),
      ),
    );
  }
}
