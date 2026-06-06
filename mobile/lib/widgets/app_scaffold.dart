import 'package:flutter/material.dart';

import '../screens/booking_tracking_screen.dart';
import '../screens/customer_profile_screen.dart';
import '../screens/home_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/service_listing_screen.dart';
import '../theme/app_theme.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.title,
    required this.body,
    this.currentIndex,
    this.actions,
    this.floatingActionButton,
  });

  final String title;
  final Widget body;
  final int? currentIndex;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  static const _routes = [
    HomeScreen.routeName,
    ServiceListingScreen.routeName,
    BookingTrackingScreen.routeName,
    NotificationsScreen.routeName,
    CustomerProfileScreen.routeName,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(child: body),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: currentIndex == null
          ? null
          : NavigationBar(
              selectedIndex: currentIndex!,
              onDestinationSelected: (index) {
                final route = _routes[index];
                if (ModalRoute.of(context)?.settings.name == route) {
                  return;
                }
                Navigator.pushNamedAndRemoveUntil(context, route, (item) => false);
              },
              destinations: const [
                NavigationDestination(
                  selectedIcon: Icon(Icons.home_rounded),
                  icon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.search_rounded),
                  icon: Icon(Icons.search_outlined),
                  label: 'Services',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.route_rounded),
                  icon: Icon(Icons.route_outlined),
                  label: 'Track',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.notifications_rounded),
                  icon: Icon(Icons.notifications_none_rounded),
                  label: 'Updates',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.person_rounded),
                  icon: Icon(Icons.person_outline_rounded),
                  label: 'Profile',
                ),
              ],
            ),
    );
  }
}

class PagePadding extends StatelessWidget {
  const PagePadding({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: child,
    );
  }
}

class LocalCard extends StatelessWidget {
  const LocalCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color = Colors.white,
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.line),
        boxShadow: [
          BoxShadow(
            color: AppTheme.ink.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return content;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: content,
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        if (actionLabel != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.color,
  });

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color),
    );
  }
}
