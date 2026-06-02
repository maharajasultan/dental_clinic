import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/dummy_data.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';
import '../widgets/doctor_card.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDayFilter = 0; // 0 = Semua

  // Mapping index filter → weekday
  static const _filterDays = [0, 2, 3, 4, 6, 7]; // 0=Semua
  static const _filterLabels = [
    'Semua',
    'Selasa',
    'Rabu',
    'Kamis',
    'Sabtu',
    'Minggu',
  ];

  List<Doctor> get _filteredDoctors {
    if (_filterDays[_selectedDayFilter] == 0) return DummyData.doctors;
    final day = _filterDays[_selectedDayFilter];
    return DummyData.doctors.where((d) => d.workDays.contains(day)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    final isMedium = MediaQuery.of(context).size.width > 1100;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Page Header ─────────────────────────────────────────────────────
          _ScheduleHeader(),

          // ── Closed Days Notice ──────────────────────────────────────────────
          _ClosedDaysNotice(),

          // ── Body ────────────────────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 80 : 20,
              vertical: isWide ? 48 : 28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Filter Bar ────────────────────────────────────────────────
                _FilterBar(
                  selectedIndex: _selectedDayFilter,
                  labels: _filterLabels,
                  onSelected: (i) => setState(() => _selectedDayFilter = i),
                ),

                const SizedBox(height: 8),

                // Result count
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 28),
                  child: Row(
                    children: [
                      Text(
                        'Menampilkan ',
                        style: GoogleFonts.lato(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryVeryLight,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          '${_filteredDoctors.length} dokter',
                          style: GoogleFonts.lato(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                      Text(
                        _selectedDayFilter == 0
                            ? ' dari semua jadwal'
                            : ' yang bertugas hari ${_filterLabels[_selectedDayFilter]}',
                        style: GoogleFonts.lato(
                          fontSize: 14,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Doctor Grid ───────────────────────────────────────────────
                _filteredDoctors.isEmpty
                    ? _EmptyState()
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isMedium ? 3 : (isWide ? 2 : 1),
                          crossAxisSpacing: 24,
                          mainAxisSpacing: 24,
                          childAspectRatio: isMedium ? 0.58 : (isWide ? 0.55 : 0.90),
                        ),
                        itemCount: _filteredDoctors.length,
                        itemBuilder: (ctx, i) =>
                            DoctorCard(doctor: _filteredDoctors[i]),
                      ),

                const SizedBox(height: 48),

                // ── Operational Info Card ──────────────────────────────────────
                _OperationalInfoCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Page Header ───────────────────────────────────────────────────────────────
class _ScheduleHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFEAF4F3),
            Color(0xFFF8F5F0),
          ],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 56 : 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Breadcrumb
          Row(
            children: [
              const Icon(Icons.home_rounded,
                  size: 14, color: AppTheme.textLight),
              const SizedBox(width: 6),
              Text(
                '/',
                style: GoogleFonts.lato(
                    fontSize: 13, color: AppTheme.textLight),
              ),
              const SizedBox(width: 6),
              Text(
                'Jadwal Dokter',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Jadwal Dokter',
            style: GoogleFonts.playfairDisplay(
              fontSize: isWide ? 44 : 32,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
              letterSpacing: -1.0,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'Temukan dokter spesialis yang tepat untuk kebutuhan '
              'kesehatan gigi Anda. Klinik kami beroperasi setiap hari '
              'kecuali Senin dan Jumat.',
              style: GoogleFonts.lato(
                fontSize: isWide ? 16 : 14,
                color: AppTheme.textSecondary,
                height: 1.7,
              ),
            ),
          ),
          const SizedBox(height: 28),
          // Quick stats
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: [
              _QuickChip(
                icon: Icons.people_rounded,
                label: '${DummyData.doctors.length} Dokter Tersedia',
                color: AppTheme.primary,
              ),
              _QuickChip(
                icon: Icons.access_time_rounded,
                label: '08:00 – 18:00',
                color: AppTheme.avatarBlue,
              ),
              _QuickChip(
                icon: Icons.event_available_rounded,
                label: 'Sel – Kam & Sab – Min',
                color: AppTheme.success,
              ),
              _QuickChip(
                icon: Icons.block_rounded,
                label: 'Tutup: Sen & Jum',
                color: AppTheme.error,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _QuickChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 7),
          Text(
            label,
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Closed Days Notice ─────────────────────────────────────────────────────────
class _ClosedDaysNotice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppTheme.errorLight,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.warning_amber_rounded,
              size: 18, color: AppTheme.error),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              'Klinik TUTUP setiap hari Senin dan Jumat. '
              'Status ketersediaan dokter di bawah mencerminkan hari buka klinik.',
              style: GoogleFonts.lato(
                fontSize: 13,
                color: AppTheme.error,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Filter Bar ─────────────────────────────────────────────────────────────────
class _FilterBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> labels;
  final Function(int) onSelected;

  const _FilterBar({
    required this.selectedIndex,
    required this.labels,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Filter Berdasarkan Hari',
          style: GoogleFonts.lato(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppTheme.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(labels.length, (i) {
              final isSelected = selectedIndex == i;
              // Closed days are Senin & Jumat — not in filter list, so all safe
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _FilterChip(
                  label: labels[i],
                  isSelected: isSelected,
                  onTap: () => onSelected(i),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppTheme.primary
                : _hovered
                    ? AppTheme.primaryVeryLight
                    : AppTheme.surface,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
              color: widget.isSelected
                  ? AppTheme.primary
                  : _hovered
                      ? AppTheme.primary.withOpacity(0.4)
                      : AppTheme.divider,
              width: widget.isSelected ? 2 : 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.lato(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: widget.isSelected
                  ? Colors.white
                  : _hovered
                      ? AppTheme.primary
                      : AppTheme.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Empty State ────────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.event_busy_outlined,
                size: 40,
                color: AppTheme.textLight,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Tidak ada dokter yang bertugas',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Silakan pilih hari lain untuk melihat jadwal dokter.',
              style: GoogleFonts.lato(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Operational Info Card ──────────────────────────────────────────────────────
class _OperationalInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      padding: EdgeInsets.all(isWide ? 36 : 24),
      decoration: BoxDecoration(
        color: AppTheme.primaryDark,
        borderRadius: BorderRadius.circular(24),
      ),
      child: isWide
          ? Row(
              children: [
                Expanded(child: _InfoContent()),
                const SizedBox(width: 40),
                _DayScheduleTable(),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoContent(),
                const SizedBox(height: 28),
                _DayScheduleTable(),
              ],
            ),
    );
  }
}

class _InfoContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppTheme.accent.withOpacity(0.2),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            'Informasi Operasional',
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.accent,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Jam Buka\nKlinik Kami',
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Klinik kami beroperasi 5 hari dalam seminggu. '
          'Khusus hari Senin dan Jumat, klinik kami tutup untuk '
          'keperluan administrasi dan pelatihan tim medis.',
          style: GoogleFonts.lato(
            fontSize: 14,
            color: Colors.white60,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.errorLight.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppTheme.error.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.do_not_disturb_on_outlined,
                  size: 16, color: AppTheme.error),
              const SizedBox(width: 8),
              Text(
                'Senin & Jumat: Klinik TUTUP',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.error,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayScheduleTable extends StatelessWidget {
  static const _schedule = [
    {'day': 'Senin', 'hours': 'TUTUP', 'open': false},
    {'day': 'Selasa', 'hours': '08:00 – 18:00', 'open': true},
    {'day': 'Rabu', 'hours': '08:00 – 18:00', 'open': true},
    {'day': 'Kamis', 'hours': '08:00 – 18:00', 'open': true},
    {'day': 'Jumat', 'hours': 'TUTUP', 'open': false},
    {'day': 'Sabtu', 'hours': '08:00 – 18:00', 'open': true},
    {'day': 'Minggu', 'hours': '08:00 – 18:00', 'open': true},
  ];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday;
    const dayIndexMap = {
      'Senin': 1, 'Selasa': 2, 'Rabu': 3, 'Kamis': 4,
      'Jumat': 5, 'Sabtu': 6, 'Minggu': 7,
    };

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Column(
        children: _schedule.map((s) {
          final isOpen = s['open'] as bool;
          final dayName = s['day'] as String;
          final isToday = dayIndexMap[dayName] == today;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 70,
                  child: Text(
                    dayName,
                    style: GoogleFonts.lato(
                      fontSize: 13,
                      color: isToday
                          ? AppTheme.accent
                          : Colors.white70,
                      fontWeight: isToday
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    s['hours'] as String,
                    style: GoogleFonts.lato(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isOpen
                          ? Colors.white
                          : AppTheme.error,
                    ),
                  ),
                ),
                if (isToday)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      'Hari Ini',
                      style: GoogleFonts.lato(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}