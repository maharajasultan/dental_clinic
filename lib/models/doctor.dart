import 'package:flutter/material.dart';

class Doctor {
  final String id;
  final String name;
  final String title;
  final String specialization;
  final List<int> workDays; // DateTime.weekday: 1=Senin,...,7=Minggu
  final String workHoursStart;
  final String workHoursEnd;
  final String description;
  final Color avatarColor;
  final String education;
  final String experience; // e.g. "10+ tahun"

  const Doctor({
    required this.id,
    required this.name,
    required this.title,
    required this.specialization,
    required this.workDays,
    required this.workHoursStart,
    required this.workHoursEnd,
    required this.description,
    required this.avatarColor,
    required this.education,
    required this.experience,
  });

  // ── Computed Properties ───────────────────────────────────────────────────

  String get fullName => '$title $name';

  String get workHours => '$workHoursStart – $workHoursEnd';

  /// Returns initials from name (first two words' first letters)
  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  /// Checks if this doctor works on a given weekday.
  /// Automatically returns false if clinic is closed (Monday=1, Friday=5).
  bool isAvailableOnDay(int weekday) {
    // Klinik TUTUP setiap hari Senin (1) dan Jumat (5)
    if (weekday == DateTime.monday || weekday == DateTime.friday) {
      return false;
    }
    return workDays.contains(weekday);
  }

  /// Whether this doctor is available today
  bool get isAvailableToday {
    return isAvailableOnDay(DateTime.now().weekday);
  }

  /// Whether the clinic itself is open today (regardless of doctor schedule)
  bool get isClinicOpenToday {
    final today = DateTime.now().weekday;
    return today != DateTime.monday && today != DateTime.friday;
  }

  /// Returns a human-readable string of work days in Indonesian
  String get workDaysString {
    const dayNames = {
      1: 'Senin',
      2: 'Selasa',
      3: 'Rabu',
      4: 'Kamis',
      5: 'Jumat',
      6: 'Sabtu',
      7: 'Minggu',
    };
    final sorted = List<int>.from(workDays)..sort();
    return sorted.map((d) => dayNames[d] ?? '').join(', ');
  }

  /// Short day abbreviations for display chips
  String get workDaysShort {
    const dayAbbr = {
      1: 'Sen',
      2: 'Sel',
      3: 'Rab',
      4: 'Kam',
      5: 'Jum',
      6: 'Sab',
      7: 'Min',
    };
    final sorted = List<int>.from(workDays)..sort();
    return sorted.map((d) => dayAbbr[d] ?? '').join(' · ');
  }
}