import 'package:flutter/material.dart';

import 'screens/auth_screen.dart';
import 'screens/booking_calendar_screen.dart';
import 'screens/booking_tracking_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/customer_profile_screen.dart';
import 'screens/home_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/provider_profile_screen.dart';
import 'screens/quote_request_screen.dart';
import 'screens/service_details_screen.dart';
import 'screens/service_listing_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const HomeServeApp());
}

class HomeServeApp extends StatelessWidget {
  const HomeServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HomeServe Booking',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        AuthScreen.routeName: (_) => const AuthScreen(),
        HomeScreen.routeName: (_) => const HomeScreen(),
        ServiceListingScreen.routeName: (_) => const ServiceListingScreen(),
        ServiceDetailsScreen.routeName: (_) => const ServiceDetailsScreen(),
        ProviderProfileScreen.routeName: (_) => const ProviderProfileScreen(),
        BookingCalendarScreen.routeName: (_) => const BookingCalendarScreen(),
        QuoteRequestScreen.routeName: (_) => const QuoteRequestScreen(),
        CheckoutScreen.routeName: (_) => const CheckoutScreen(),
        BookingTrackingScreen.routeName: (_) => const BookingTrackingScreen(),
        NotificationsScreen.routeName: (_) => const NotificationsScreen(),
        CustomerProfileScreen.routeName: (_) => const CustomerProfileScreen(),
      },
    );
  }
}
