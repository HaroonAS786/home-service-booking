import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'home_service_models.dart';

const categories = [
  ServiceCategory(
    name: 'Cleaning',
    description: 'Home, apartment, move-out, and recurring cleaning.',
    icon: Icons.cleaning_services_rounded,
    accent: AppTheme.primary,
  ),
  ServiceCategory(
    name: 'HVAC',
    description: 'AC repair, heating tune-ups, diagnostics, and installs.',
    icon: Icons.ac_unit_rounded,
    accent: AppTheme.teal,
  ),
  ServiceCategory(
    name: 'Plumbing',
    description: 'Leaks, drains, fixture installs, and emergency repairs.',
    icon: Icons.plumbing_rounded,
    accent: AppTheme.coral,
  ),
  ServiceCategory(
    name: 'Handyman',
    description: 'Repairs, mounting, assembly, drywall, and odd jobs.',
    icon: Icons.handyman_rounded,
    accent: AppTheme.amber,
  ),
  ServiceCategory(
    name: 'Lawn Care',
    description: 'Mowing, cleanup, edging, and regular maintenance.',
    icon: Icons.grass_rounded,
    accent: AppTheme.green,
  ),
  ServiceCategory(
    name: 'Pest Control',
    description: 'Inspection and treatment for common household pests.',
    icon: Icons.pest_control_rounded,
    accent: AppTheme.navy,
  ),
];

const services = [
  HomeService(
    name: 'Standard Home Cleaning',
    category: 'Cleaning',
    provider: 'BrightNest Cleaning Co.',
    location: 'Austin, United States',
    price: '89',
    currency: 'USD',
    duration: '2.5 hrs',
    rating: 4.9,
    requiresQuote: false,
    accent: AppTheme.primary,
  ),
  HomeService(
    name: 'AC Diagnostic Visit',
    category: 'HVAC',
    provider: 'ClimateGuard HVAC',
    location: 'Dubai, UAE',
    price: '199',
    currency: 'AED',
    duration: '90 min',
    rating: 4.8,
    requiresQuote: false,
    accent: AppTheme.teal,
  ),
  HomeService(
    name: 'Leak Repair Callout',
    category: 'Plumbing',
    provider: 'FlowFix Plumbing',
    location: 'London, United Kingdom',
    price: '95',
    currency: 'GBP',
    duration: '90 min',
    rating: 4.7,
    requiresQuote: false,
    accent: AppTheme.coral,
  ),
  HomeService(
    name: 'Move-Out Deep Clean',
    category: 'Cleaning',
    provider: 'BrightNest Cleaning Co.',
    location: 'Austin, United States',
    price: 'Quote',
    currency: '',
    duration: '5 hrs',
    rating: 4.9,
    requiresQuote: true,
    accent: AppTheme.primary,
  ),
];

const featuredProvider = Provider(
  businessName: 'BrightNest Cleaning Co.',
  tagline: 'Reliable cleaners for busy homes and short-term rentals.',
  serviceArea: 'Austin metro',
  country: 'United States',
  rating: 4.9,
  completedJobs: 1240,
  responseTime: 'Usually responds in 12 minutes',
  insurance: 'General liability insured',
);

const bookingSteps = [
  BookingStep(
    title: 'Request received',
    status: 'Done',
    detail: 'Your booking was sent to BrightNest.',
    icon: Icons.receipt_long_rounded,
    accent: AppTheme.green,
  ),
  BookingStep(
    title: 'Provider confirmed',
    status: 'Current',
    detail: 'Ava confirmed your appointment for Tuesday.',
    icon: Icons.verified_rounded,
    accent: AppTheme.primary,
  ),
  BookingStep(
    title: 'Service in progress',
    status: 'Upcoming',
    detail: 'Track arrival and job progress here.',
    icon: Icons.home_repair_service_rounded,
    accent: AppTheme.amber,
  ),
  BookingStep(
    title: 'Completed',
    status: 'Upcoming',
    detail: 'Pay, review, and download receipt.',
    icon: Icons.check_circle_rounded,
    accent: AppTheme.navy,
  ),
];

const notifications = [
  NotificationItem(
    title: 'Booking confirmed',
    body: 'BrightNest confirmed your cleaning appointment for Tuesday at 10:00 AM.',
    time: '10m',
    icon: Icons.event_available_rounded,
    accent: AppTheme.green,
  ),
  NotificationItem(
    title: 'Checkout ready',
    body: 'Payment authorization is ready for your scheduled service.',
    time: '1h',
    icon: Icons.credit_card_rounded,
    accent: AppTheme.primary,
  ),
  NotificationItem(
    title: 'Quote request sent',
    body: 'Providers can review your move-out cleaning request and prepare an estimate.',
    time: 'Yesterday',
    icon: Icons.request_quote_rounded,
    accent: AppTheme.amber,
  ),
];

const bookingDays = ['Mon 8', 'Tue 9', 'Wed 10', 'Thu 11', 'Fri 12'];
const bookingTimes = ['8:00 AM', '10:00 AM', '1:30 PM', '3:00 PM', '5:30 PM'];
