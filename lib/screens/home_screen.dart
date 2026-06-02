import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/dummy_data.dart';
import '../theme/app_theme.dart';
import '../utils/navigator_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _ClinicClosedBanner(),
          _HeroSection(),
          _StatsSection(),
          _ServicesSection(),
          _AdvantagesSection(),
          _CtaBannerSection(),
          _FooterSection(),
        ],
      ),
    );
  }
}

// ── Clinic Closed Today Banner ────────────────────────────────────────────────
class _ClinicClosedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday;
    final isClosed = today == DateTime.monday || today == DateTime.friday;
    if (!isClosed) return const SizedBox.shrink();

    const dayNames = {1: 'Senin', 5: 'Jumat'};
    return Container(
      width: double.infinity,
      color: AppTheme.warningLight,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.info_outline_rounded,
              color: AppTheme.warning, size: 18),
          const SizedBox(width: 8),
          Flexible( 
          child:Text(
            'Klinik kami TUTUP setiap hari ${dayNames[today]}. '
            'Kami kembali beroperasi pada hari Selasa s/d Kamis dan Sabtu s/d Minggu.',
            style: GoogleFonts.lato(
              fontSize: 13,
              color: AppTheme.warning,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          )
        ],
      ),
    );
  }
}

// ── Hero Section ──────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF8F5F0),
            Color(0xFFEAF4F3),
            Color(0xFFF4F1EC),
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Decorative circles in background
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primary.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            left: -40,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.accent.withOpacity(0.08),
              ),
            ),
          ),
          // Main content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 80 : 24,
              vertical: isWide ? 80 : 48,
            ),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: _HeroText()),
                      const SizedBox(width: 60),
                      Expanded(flex: 4, child: _HeroInfoCard()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroText(),
                      const SizedBox(height: 48),
                      _HeroInfoCard(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.accentLight,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppTheme.accent.withOpacity(0.4)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🦷', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 8),
              Text(
                'Klinik Gigi Terpercaya Sejak 2012',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.accent,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Main headline
        Text(
          'Senyum Sehat,',
          style: GoogleFonts.playfairDisplay(
            fontSize: isWide ? 56 : 38,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        ),
        Text(
          'Hidup Bahagia',
          style: GoogleFonts.playfairDisplay(
            fontSize: isWide ? 56 : 38,
            fontWeight: FontWeight.w700,
            color: AppTheme.primary,
            height: 1.1,
            letterSpacing: -1.5,
          ),
        ),

        const SizedBox(height: 20),

        // Subtitle
        Text(
          'Kami hadir dengan tim 6 dokter spesialis gigi berpengalaman '
          'untuk memberikan pelayanan terbaik bagi Anda dan keluarga. '
          'Nyaman, modern, dan terjangkau.',
          style: GoogleFonts.lato(
            fontSize: isWide ? 17 : 15,
            color: AppTheme.textSecondary,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 36),

        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            Builder(builder: (ctx) {
              return ElevatedButton.icon(
                onPressed: () {
                  // Baru — pakai AppNavigator
                  AppNavigator.of(context)?.navigateTo(1);
                },
                icon: const Icon(Icons.calendar_month_rounded, size: 18),
                label: const Text('Jadwal Dokter'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              );
            }),
            Builder(builder: (ctx) {
              return OutlinedButton.icon(
                onPressed: () {
                  // Baru — pakai AppNavigator
                  AppNavigator.of(context)?.navigateTo(1);
                },
                icon: const Icon(Icons.book_online_rounded, size: 18),
                label: const Text('Buat Reservasi'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primary,
                  side: const BorderSide(color: AppTheme.primary, width: 2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }
}

// ── Hero Info Card ─────────────────────────────────────────────────────────────
class _HeroInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday;
    final isClosed = today == DateTime.monday || today == DateTime.friday;
    const dayMap = {
      1: 'Senin',
      2: 'Selasa',
      3: 'Rabu',
      4: 'Kamis',
      5: 'Jumat',
      6: 'Sabtu',
      7: 'Minggu',
    };

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
            color: AppTheme.cardShadow,
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            decoration: const BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                const Icon(Icons.local_hospital_rounded,
                    color: Colors.white, size: 22),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Klinik Dental Sehat',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Jakarta Selatan',
                      style: GoogleFonts.lato(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Today status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color:
                        isClosed ? AppTheme.errorLight : AppTheme.successLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isClosed
                            ? Icons.door_front_door_outlined
                            : Icons.check_circle_outline_rounded,
                        color: isClosed ? AppTheme.error : AppTheme.success,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hari ini, ${dayMap[today] ?? ''}',
                              style: GoogleFonts.lato(
                                fontSize: 12,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            Text(
                              isClosed ? 'Klinik Tutup' : 'Klinik Buka',
                              style: GoogleFonts.lato(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: isClosed
                                    ? AppTheme.error
                                    : AppTheme.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),

                // Operational hours
                _CardInfoRow(
                  icon: Icons.access_time_rounded,
                  label: 'Jam Operasional',
                  value: '08:00 – 18:00',
                ),
                const SizedBox(height: 12),
                _CardInfoRow(
                  icon: Icons.calendar_month_rounded,
                  label: 'Hari Buka',
                  value: 'Selasa – Kamis & Sabtu – Minggu',
                ),
                const SizedBox(height: 12),
                _CardInfoRow(
                  icon: Icons.block_rounded,
                  label: 'Hari Tutup',
                  value: 'Senin & Jumat',
                  valueColor: AppTheme.error,
                ),
                const SizedBox(height: 12),
                _CardInfoRow(
                  icon: Icons.phone_rounded,
                  label: 'Telepon',
                  value: DummyData.clinicPhone,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _CardInfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppTheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.lato(
                  fontSize: 11,
                  color: AppTheme.textLight,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? AppTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Stats Section ──────────────────────────────────────────────────────────────
class _StatsSection extends StatelessWidget {
  static const _stats = [
    {'value': '5.000+', 'label': 'Pasien Puas', 'icon': Icons.favorite_rounded},
    {
      'value': '6',
      'label': 'Dokter Spesialis',
      'icon': Icons.medical_services_rounded
    },
    {
      'value': '12+',
      'label': 'Tahun Berpengalaman',
      'icon': Icons.workspace_premium_rounded
    },
    {'value': '6', 'label': 'Layanan Unggulan', 'icon': Icons.star_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;

    return Container(
      color: AppTheme.primary,
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: isWide ? 48 : 32),
      child: isWide
          ? Row(
              children: _stats
                  .map((s) => Expanded(child: _StatItem(stat: s)))
                  .toList(),
            )
          : GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.6,
              children: _stats.map((s) => _StatItem(stat: s)).toList(),
            ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final Map<String, dynamic> stat;
  const _StatItem({required this.stat});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(stat['icon'] as IconData, color: AppTheme.accent, size: 28),
        const SizedBox(height: 8),
        Text(
          stat['value'] as String,
          style: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          stat['label'] as String,
          style: GoogleFonts.lato(
            fontSize: 13,
            color: Colors.white70,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// ── Services Section ───────────────────────────────────────────────────────────
class _ServicesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;
    final isMedium = MediaQuery.of(context).size.width > 900;

    return Container(
      color: AppTheme.background,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 80 : 48,
      ),
      child: Column(
        children: [
          _SectionHeader(
            tag: 'Layanan Kami',
            title: 'Layanan Unggulan\nKlinik Dental Sehat',
            subtitle:
                'Kami menyediakan berbagai layanan kesehatan gigi komprehensif '
                'dengan didukung teknologi terkini dan tenaga ahli berpengalaman.',
          ),
          const SizedBox(height: 48),
          GridView.count(
            crossAxisCount: isMedium ? 3 : (isWide ? 2 : 1),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: isMedium ? 1.5 : (isWide ? 2.0 : 2.2),
            children: DummyData.services
                .map((s) => _ServiceCard(service: s))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final Map<String, dynamic> service;
  const _ServiceCard({required this.service});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.service['color'] as Color;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered ? color : AppTheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: _hovered ? color : AppTheme.divider, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: _hovered ? color.withOpacity(0.25) : AppTheme.cardShadow,
              blurRadius: _hovered ? 20 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: _hovered
                    ? Colors.white.withOpacity(0.2)
                    : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                widget.service['icon'] as IconData,
                color: _hovered ? Colors.white : color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.service['title'] as String,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _hovered ? Colors.white : AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.service['description'] as String,
                    style: GoogleFonts.lato(
                      fontSize: 12,
                      color: _hovered
                          ? Colors.white.withOpacity(0.85)
                          : AppTheme.textSecondary,
                      height: 1.5,
                    ),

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

// ── Advantages Section ─────────────────────────────────────────────────────────
class _AdvantagesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      color: AppTheme.primaryVeryLight,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 80 : 48,
      ),
      child: Column(
        children: [
          _SectionHeader(
            tag: 'Keunggulan Kami',
            title: 'Mengapa Pilih\nKlinik Dental Sehat?',
            subtitle:
                'Komitmen kami adalah memberikan pengalaman perawatan gigi '
                'terbaik yang aman, nyaman, dan terpercaya.',
          ),
          const SizedBox(height: 48),
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: DummyData.advantages
                      .map((a) => Expanded(child: _AdvantageCard(advantage: a)))
                      .toList(),
                )
              : Column(
                  children: DummyData.advantages
                      .map((a) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _AdvantageCard(advantage: a),
                          ))
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _AdvantageCard extends StatelessWidget {
  final Map<String, dynamic> advantage;
  const _AdvantageCard({required this.advantage});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              advantage['icon'] as IconData,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            advantage['title'] as String,
            style: GoogleFonts.playfairDisplay(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            advantage['description'] as String,
            style: GoogleFonts.lato(
              fontSize: 13,
              color: AppTheme.textSecondary,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── CTA Banner ─────────────────────────────────────────────────────────────────
class _CtaBannerSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;
    return Container(
      width: double.infinity,
      color: AppTheme.primaryDark,
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: isWide ? 64 : 48),
      child: Column(
        children: [
          const Text('✨', style: TextStyle(fontSize: 36)),
          const SizedBox(height: 16),
          Text(
            'Siap untuk Merawat\nKesehatan Gigi Anda?',
            style: GoogleFonts.playfairDisplay(
              fontSize: isWide ? 36 : 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.25,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Jadwalkan kunjungan Anda sekarang dan dapatkan konsultasi awal gratis '
            'bersama dokter spesialis kami.',
            style: GoogleFonts.lato(
              fontSize: 16,
              color: Colors.white70,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Builder(builder: (ctx) {
            return ElevatedButton.icon(
              onPressed: () {
                // Find MainShell ancestor and navigate to reservation
                final scaffold = Scaffold.of(ctx);
                if (!scaffold.hasDrawer) {
                  // Use global navigation approach
                }
                // Simple approach: use AppNavigator InheritedWidget
                _navigateToReservation(ctx);
              },
              icon: const Icon(Icons.calendar_today_rounded, size: 18),
              label: const Text('Buat Reservasi Sekarang'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accent,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                textStyle: GoogleFonts.lato(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  void _navigateToReservation(BuildContext context) {
    // Baru — pakai AppNavigator
    AppNavigator.of(context)?.navigateTo(1);
  }
}

// ── Footer Section ─────────────────────────────────────────────────────────────
class _FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;

    return Container(
      color: AppTheme.textPrimary,
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: isWide ? 48 : 32),
      child: Column(
        children: [
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _FooterBrand()),
                const SizedBox(width: 48),
                Expanded(flex: 2, child: _FooterContact()),
                const SizedBox(width: 48),
                Expanded(flex: 2, child: _FooterHours()),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _FooterBrand(),
                const SizedBox(height: 32),
                _FooterContact(),
                const SizedBox(height: 32),
                _FooterHours(),
              ],
            ),
          const SizedBox(height: 32),
          Divider(color: Colors.white.withOpacity(0.15), height: 1),
          const SizedBox(height: 20),
          Text(
            '© ${DateTime.now().year} Klinik Dental Sehat. Semua hak dilindungi.',
            style: GoogleFonts.lato(
              fontSize: 13,
              color: Colors.white38,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _FooterBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.medical_services_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Dental Sehat',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          DummyData.clinicDescription,
          style: GoogleFonts.lato(
            fontSize: 13,
            color: Colors.white54,
            height: 1.7,
          ),
          maxLines: 5,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _FooterContact extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'KONTAK',
          style: GoogleFonts.lato(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppTheme.accent,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        _FooterContactRow(
            icon: Icons.location_on_rounded, text: DummyData.clinicAddress),
        const SizedBox(height: 10),
        _FooterContactRow(
            icon: Icons.phone_rounded, text: DummyData.clinicPhone),
        const SizedBox(height: 10),
        _FooterContactRow(
            icon: Icons.chat_rounded, text: DummyData.clinicWhatsApp),
        const SizedBox(height: 10),
        _FooterContactRow(
            icon: Icons.email_rounded, text: DummyData.clinicEmail),
      ],
    );
  }
}

class _FooterContactRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _FooterContactRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: AppTheme.primaryLight),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.lato(
              fontSize: 13,
              color: Colors.white60,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterHours extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'JAM OPERASIONAL',
          style: GoogleFonts.lato(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppTheme.accent,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        _FooterHourRow('Selasa – Kamis', '08:00 – 18:00', open: true),
        const SizedBox(height: 8),
        _FooterHourRow('Sabtu – Minggu', '08:00 – 18:00', open: true),
        const SizedBox(height: 8),
        _FooterHourRow('Senin & Jumat', 'TUTUP', open: false),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.errorLight.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.error.withOpacity(0.4)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.info_outline_rounded,
                  size: 14, color: AppTheme.error),
              const SizedBox(width: 8),
              Text(
                'Senin & Jumat libur operasional',
                style: GoogleFonts.lato(
                  fontSize: 11,
                  color: AppTheme.error.withOpacity(0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FooterHourRow extends StatelessWidget {
  final String day;
  final String hours;
  final bool open;
  const _FooterHourRow(this.day, this.hours, {required this.open});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          day,
          style: GoogleFonts.lato(fontSize: 13, color: Colors.white60),
        ),
        Text(
          hours,
          style: GoogleFonts.lato(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: open ? Colors.white70 : AppTheme.error,
          ),
        ),
      ],
    );
  }
}

// ── Section Header Shared Widget ──────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String subtitle;

  const _SectionHeader({
    required this.tag,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(
            color: AppTheme.primaryVeryLight,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppTheme.primaryLight.withOpacity(0.4)),
          ),
          child: Text(
            tag,
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.primary,
              letterSpacing: 0.8,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Text(
            subtitle,
            style: GoogleFonts.lato(
              fontSize: 15,
              color: AppTheme.textSecondary,
              height: 1.7,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
