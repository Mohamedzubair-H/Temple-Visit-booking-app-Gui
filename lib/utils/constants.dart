import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFFF6B35);
  static const secondary = Color(0xFFFFA500);
  static const accent = Color(0xFFFFD700);
  static const background = Color(0xFFFFF8F0);
  static const cardBg = Colors.white;
  static const textDark = Color(0xFF2D3436);
  static const textLight = Color(0xFF636E72);
  static const success = Color(0xFF00B894);
}

class IdTypes {
  static const List<String> types = [
    'Aadhaar Card',
    'PAN Card',
    'Passport',
    'Driving License',
    'Voter ID',
    'Other Government ID',
  ];
}

class TimeSlot {
  final String id;
  final String label;
  final String time;
  final String icon;

  const TimeSlot({
    required this.id,
    required this.label,
    required this.time,
    required this.icon,
  });

  static const List<TimeSlot> slots = [
    TimeSlot(
      id: 'morning',
      label: 'Morning Darshan',
      time: '6:00 AM - 9:00 AM',
      icon: '🌅',
    ),
    TimeSlot(
      id: 'afternoon',
      label: 'Afternoon Darshan',
      time: '12:00 PM - 3:00 PM',
      icon: '☀️',
    ),
    TimeSlot(
      id: 'evening',
      label: 'Evening Darshan',
      time: '6:00 PM - 9:00 PM',
      icon: '🌆',
    ),
  ];
}
