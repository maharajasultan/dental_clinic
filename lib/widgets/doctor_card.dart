import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';

class DoctorCard extends StatefulWidget {
  final Doctor doctor;

  const DoctorCard({super.key, required this.doctor});

  @override
  State<DoctorCard> createState() => _DoctorCardState();
}

class _DoctorCardState extends State<DoctorCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final doc = widget.doctor;
    final isAvailable = doc.isAvailableToday;
    final isClinicOpen = doc.isClinicOpenToday;

    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: _isHovered
            ? (Matrix4.identity()..translate(0, -4, 0))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? doc.avatarColor.withOpacity(0.4)
                : AppTheme.divider,
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? doc.avatarColor.withOpacity(0.18)
                  : AppTheme.cardShadow,
              blurRadius: _isHovered ? 28 : 12,
              offset: Offset(0, _isHovered ? 10 : 4),
              spreadRadius: _isHovered ? 2 : 0,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Colored header bar ──────────────────────────────────────────
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: doc.avatarColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Avatar + Name ─────────────────────────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Avatar
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              doc.avatarColor,
                              doc.avatarColor.withOpacity(0.75),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: doc.avatarColor.withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            doc.initials,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Name & Specialization
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doc.fullName,
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: doc.avatarColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Text(
                                doc.specialization,
                                style: GoogleFonts.lato(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: doc.avatarColor,
                                  letterSpacing: 0.2,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  const Divider(color: AppTheme.divider, height: 1),
                  const SizedBox(height: 16),

                  // ── Doctor Info Rows ──────────────────────────────────────
                  _InfoRow(
                    icon: Icons.school_outlined,
                    iconColor: doc.avatarColor,
                    text: doc.education,
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.timer_outlined,
                    iconColor: doc.avatarColor,
                    text: 'Pengalaman: ${doc.experience}',
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.access_time_rounded,
                    iconColor: doc.avatarColor,
                    text: 'Jam Praktik: ${doc.workHours}',
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.calendar_today_rounded,
                    iconColor: doc.avatarColor,
                    text: 'Hari Kerja: ${doc.workDaysString}',
                  ),

                  const SizedBox(height: 14),

                  // ── Description ───────────────────────────────────────────
                  Text(
                    doc.description,
                    style: GoogleFonts.lato(
                      fontSize: 13,
                      color: AppTheme.textSecondary,
                      height: 1.65,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 18),

                  // ── Availability Badge ────────────────────────────────────
                  _AvailabilityBadge(
                    isAvailable: isAvailable,
                    isClinicOpen: isClinicOpen,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Helper Widgets ────────────────────────────────────────────────────────────

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 15, color: iconColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.lato(
              fontSize: 13,
              color: AppTheme.textSecondary,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  final bool isAvailable;
  final bool isClinicOpen;

  const _AvailabilityBadge({
    required this.isAvailable,
    required this.isClinicOpen,
  });

  @override
  Widget build(BuildContext context) {
    late Color bgColor;
    late Color textColor;
    late IconData icon;
    late String label;

    if (!isClinicOpen) {
      bgColor = AppTheme.errorLight;
      textColor = AppTheme.error;
      icon = Icons.door_front_door_outlined;
      label = 'Klinik Tutup Hari Ini';
    } else if (isAvailable) {
      bgColor = AppTheme.successLight;
      textColor = AppTheme.success;
      icon = Icons.check_circle_outline_rounded;
      label = 'Tersedia Hari Ini';
    } else {
      bgColor = AppTheme.surfaceVariant;
      textColor = AppTheme.textSecondary;
      icon = Icons.event_busy_outlined;
      label = 'Tidak Praktik Hari Ini';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: textColor),
          const SizedBox(width: 7),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: textColor,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}