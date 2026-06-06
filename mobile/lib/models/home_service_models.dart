import 'package:flutter/material.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.name,
    required this.description,
    required this.icon,
    required this.accent,
  });

  final String name;
  final String description;
  final IconData icon;
  final Color accent;
}

class HomeService {
  const HomeService({
    required this.name,
    required this.category,
    required this.provider,
    required this.location,
    required this.price,
    required this.currency,
    required this.duration,
    required this.rating,
    required this.requiresQuote,
    required this.accent,
  });

  final String name;
  final String category;
  final String provider;
  final String location;
  final String price;
  final String currency;
  final String duration;
  final double rating;
  final bool requiresQuote;
  final Color accent;
}

class Provider {
  const Provider({
    required this.businessName,
    required this.tagline,
    required this.serviceArea,
    required this.country,
    required this.rating,
    required this.completedJobs,
    required this.responseTime,
    required this.insurance,
  });

  final String businessName;
  final String tagline;
  final String serviceArea;
  final String country;
  final double rating;
  final int completedJobs;
  final String responseTime;
  final String insurance;
}

class BookingStep {
  const BookingStep({
    required this.title,
    required this.status,
    required this.detail,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String status;
  final String detail;
  final IconData icon;
  final Color accent;
}

class NotificationItem {
  const NotificationItem({
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.accent,
  });

  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color accent;
}
