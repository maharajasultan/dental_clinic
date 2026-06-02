import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/dummy_data.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _AboutHeader(),
          _MissionVisionSection(),
          _HistorySection(),
          _FacilitySection(),
          _TeamSummarySection(),
          _ContactSection(),
          _MapPlaceholderSection(),
        ],
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────────
class _AboutHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFEAF4F3), Color(0xFFF4F1EC)],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 64 : 40,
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
              Text('/',
                  style: GoogleFonts.lato(
                      fontSize: 13, color: AppTheme.textLight)),
              const SizedBox(width: 6),
              Text(
                'Tentang Kami',
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 5, child: _HeaderTextBlock()),
                    const SizedBox(width: 60),
                    Expanded(flex: 4, child: _ClinicStatsCard()),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeaderTextBlock(),
                    const SizedBox(height: 40),
                    _ClinicStatsCard(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _HeaderTextBlock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppTheme.accentLight,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: AppTheme.accent.withOpacity(0.4)),
          ),
          child: Text(
            'Tentang Klinik Dental Sehat',
            style: GoogleFonts.lato(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.accent,
              letterSpacing: 0.3,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Mengenal Lebih Dekat\nKlinik Kami',
          style: GoogleFonts.playfairDisplay(
            fontSize: isWide ? 44 : 32,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
            height: 1.15,
            letterSpacing: -1.0,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          DummyData.clinicDescription,
          style: GoogleFonts.lato(
            fontSize: isWide ? 16 : 14,
            color: AppTheme.textSecondary,
            height: 1.75,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            _BadgeChip(
              icon: Icons.verified_rounded,
              label: 'Terakreditasi',
              color: AppTheme.primary,
            ),
            _BadgeChip(
              icon: Icons.workspace_premium_rounded,
              label: 'Berdiri Sejak 2012',
              color: AppTheme.accent,
            ),
            _BadgeChip(
              icon: Icons.favorite_rounded,
              label: '5.000+ Pasien',
              color: AppTheme.error,
            ),
          ],
        ),
      ],
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _BadgeChip(
      {required this.icon, required this.label, required this.color});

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

class _ClinicStatsCard extends StatelessWidget {
  static const _items = [
    {
      'icon': Icons.people_alt_rounded,
      'value': '5.000+',
      'label': 'Pasien Terlayani'
    },
    {
      'icon': Icons.medical_services_rounded,
      'value': '6',
      'label': 'Dokter Spesialis'
    },
    {'icon': Icons.star_rounded, 'value': '4.9', 'label': 'Rating Google'},
    {
      'icon': Icons.event_available_rounded,
      'value': '12+',
      'label': 'Tahun Pengalaman'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
              color: AppTheme.cardShadow, blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.local_hospital_rounded,
                    color: Colors.white, size: 18),
                const SizedBox(width: 10),
                Text(
                  DummyData.clinicName,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // PERBAIKAN 1: Menggunakan gridDelegate dengan mainAxisExtent
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              mainAxisExtent: 130, // Tinggi dipatok tetap 130px (tidak peduli rasio layar)
            ),
            children: _items.map((item) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item['icon'] as IconData,
                        color: AppTheme.primary, size: 22),
                    const SizedBox(height: 6),
                    Text(
                      item['value'] as String,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item['label'] as String,
                      style: GoogleFonts.lato(
                        fontSize: 11,
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ── Mission & Vision ───────────────────────────────────────────────────────────
class _MissionVisionSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      color: AppTheme.primary,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 72 : 48,
      ),
      child: Column(
        children: [
          Text(
            'Visi & Misi Kami',
            style: GoogleFonts.playfairDisplay(
              fontSize: isWide ? 36 : 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Landasan nilai yang menggerakkan setiap langkah pelayanan kami',
            style: GoogleFonts.lato(
              fontSize: 15,
              color: Colors.white70,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _VisiCard()),
                    const SizedBox(width: 24),
                    Expanded(child: _MisiCard()),
                    const SizedBox(width: 24),
                    Expanded(child: _NilaiCard()),
                  ],
                )
              : Column(
                  children: [
                    _VisiCard(),
                    const SizedBox(height: 20),
                    _MisiCard(),
                    const SizedBox(height: 20),
                    _NilaiCard(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _VisiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _MvCard(
      icon: Icons.visibility_rounded,
      title: 'Visi',
      content:
          'Menjadi klinik gigi pilihan utama masyarakat Indonesia yang menghadirkan '
          'layanan dental terbaik, modern, dan terjangkau dengan standar internasional.',
      accent: AppTheme.accent,
    );
  }
}

class _MisiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _MvCard(
      icon: Icons.flag_rounded,
      title: 'Misi',
      content:
          'Memberikan pelayanan kesehatan gigi yang komprehensif, personal, dan '
          'berbasis bukti ilmiah, didukung tim dokter berpengalaman dan teknologi terkini.',
      accent: const Color(0xFF80CBC4),
    );
  }
}

class _NilaiCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _MvCard(
      icon: Icons.diamond_rounded,
      title: 'Nilai Kami',
      content:
          'Integritas, profesionalisme, empati, dan inovasi. Kami percaya bahwa '
          'kepercayaan pasien adalah aset terbesar dan tanggung jawab moral kami.',
      accent: const Color(0xFFFFCC80),
    );
  }
}

class _MvCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final Color accent;

  const _MvCard({
    required this.icon,
    required this.title,
    required this.content,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.25),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 26),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: GoogleFonts.lato(
              fontSize: 14,
              color: Colors.white70,
              height: 1.75,
            ),
          ),
        ],
      ),
    );
  }
}

// ── History Section ────────────────────────────────────────────────────────────
class _HistorySection extends StatelessWidget {
  static const _milestones = [
    {
      'year': '2012',
      'title': 'Klinik Didirikan',
      'desc':
          'Klinik Dental Sehat pertama kali dibuka di Jakarta Selatan dengan 2 dokter gigi dan 1 unit perawatan.',
    },
    {
      'year': '2015',
      'title': 'Ekspansi & Spesialisasi',
      'desc':
          'Penambahan 3 dokter spesialis — Ortodonti, Bedah Mulut, dan Periodonti — untuk memperluas layanan.',
    },
    {
      'year': '2018',
      'title': 'Teknologi Digital',
      'desc':
          'Adopsi sistem digital X-Ray, intraoral scanner, dan sistem manajemen pasien berbasis cloud.',
    },
    {
      'year': '2020',
      'title': 'Protokol COVID-19',
      'desc':
          'Implementasi protokol sterilisasi ketat berstandar WHO selama pandemi, klinik tetap beroperasi aman.',
    },
    {
      'year': '2022',
      'title': '5.000 Pasien',
      'desc':
          'Tonggak pencapaian 5.000 pasien terlayani, sebuah bukti kepercayaan masyarakat Jakarta.',
    },
    {
      'year': '2024',
      'title': 'Klinik Modern',
      'desc':
          'Renovasi dan modernisasi fasilitas dengan 6 unit dental chair, ruang tunggu nyaman, dan area anak.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      color: AppTheme.background,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 72 : 48,
      ),
      child: Column(
        children: [
          _AboutSectionHeader(
            tag: 'Perjalanan Kami',
            title: 'Sejarah Klinik\nDental Sehat',
            subtitle:
                'Lebih dari satu dekade melayani masyarakat dengan dedikasi '
                'dan komitmen penuh terhadap kesehatan gigi Indonesia.',
          ),
          const SizedBox(height: 56),
          isWide
              ? _WideTimeline(milestones: _milestones)
              : _NarrowTimeline(milestones: _milestones),
        ],
      ),
    );
  }
}

class _WideTimeline extends StatelessWidget {
  final List<Map<String, String>> milestones;
  const _WideTimeline({required this.milestones});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(milestones.length, (i) {
        final isLeft = i.isEven;
        final m = milestones[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: isLeft
                      ? _TimelineContent(milestone: m, alignRight: true)
                      : const SizedBox(),
                ),
                _TimelineCenter(
                    isFirst: i == 0, isLast: i == milestones.length - 1),
                Expanded(
                  child: !isLeft
                      ? _TimelineContent(milestone: m, alignRight: false)
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _TimelineCenter extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  const _TimelineCenter({required this.isFirst, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Column(
        children: [
          if (!isFirst)
            Expanded(
              child: Center(
                child: Container(width: 2, color: AppTheme.divider),
              ),
            )
          else
            const SizedBox(height: 24),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.surface, width: 3),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withOpacity(0.4),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          if (!isLast)
            Expanded(
              child: Center(
                child: Container(width: 2, color: AppTheme.divider),
              ),
            )
          else
            const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _TimelineContent extends StatelessWidget {
  final Map<String, String> milestone;
  final bool alignRight;
  const _TimelineContent({required this.milestone, required this.alignRight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: alignRight ? 0 : 0,
        bottom: 32,
        top: 8,
      ),
      child: Align(
        alignment: alignRight ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 320),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.divider),
            boxShadow: const [
              BoxShadow(
                color: AppTheme.cardShadow,
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryVeryLight,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  milestone['year']!,
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                milestone['title']!,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                milestone['desc']!,
                style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NarrowTimeline extends StatelessWidget {
  final List<Map<String, String>> milestones;
  const _NarrowTimeline({required this.milestones});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(milestones.length, (i) {
        final m = milestones[i];
        final isLast = i == milestones.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 40,
                child: Column(
                  children: [
                    const SizedBox(height: 6),
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.surface, width: 3),
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Center(
                          child: Container(width: 2, color: AppTheme.divider),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryVeryLight,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          m['year']!,
                          style: GoogleFonts.lato(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        m['title']!,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m['desc']!,
                        style: GoogleFonts.lato(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                          height: 1.65,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

// ── Facility Section ───────────────────────────────────────────────────────────
class _FacilitySection extends StatelessWidget {
  static const _facilities = [
    {
      'icon': Icons.biotech_rounded,
      'title': 'Digital X-Ray',
      'desc': 'Sistem rontgen digital dosis rendah untuk diagnosis akurat.',
    },
    {
      'icon': Icons.document_scanner_rounded,
      'title': 'Intraoral Scanner',
      'desc':
          'Pemindai 3D intraoral untuk cetakan gigi tanpa bahan konvensional.',
    },
    {
      'icon': Icons.chair_rounded,
      'title': '6 Unit Dental Chair',
      'desc':
          'Kursi dental ergonomis premium dengan lampu LED dan sistem suction canggih.',
    },
    {
      'icon': Icons.local_hospital_rounded,
      'title': 'Ruang Sterilisasi',
      'desc': 'Ruang sterilisasi alat berstandar WHO dengan autoclave terkini.',
    },
    {
      'icon': Icons.child_friendly_rounded,
      'title': 'Ruang Anak',
      'desc':
          'Area khusus anak yang ramah dan menyenangkan agar tidak takut ke dokter gigi.',
    },
    {
      'icon': Icons.wifi_rounded,
      'title': 'WiFi & Ruang Tunggu',
      'desc': 'Ruang tunggu nyaman dengan WiFi gratis, majalah, dan minuman.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    final isMedium = MediaQuery.of(context).size.width > 1100;

    return Container(
      color: AppTheme.primaryVeryLight,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 72 : 48,
      ),
      child: Column(
        children: [
          _AboutSectionHeader(
            tag: 'Fasilitas',
            title: 'Fasilitas Modern\nStandar Internasional',
            subtitle:
                'Kami terus berinvestasi pada peralatan dan fasilitas terbaik '
                'untuk memastikan kenyamanan dan keamanan setiap pasien.',
          ),
          const SizedBox(height: 48),
          // PERBAIKAN 2: Menggunakan GridView dengan mainAxisExtent
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMedium ? 3 : (isWide ? 2 : 1),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              mainAxisExtent: 120, // Memastikan selalu punya tinggi 120px untuk semua teks dan icon
            ),
            children:
                _facilities.map((f) => _FacilityCard(facility: f)).toList(),
          ),
        ],
      ),
    );
  }
}

class _FacilityCard extends StatelessWidget {
  final Map<String, dynamic> facility;
  const _FacilityCard({required this.facility});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
            color: AppTheme.cardShadow,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.primaryVeryLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              facility['icon'] as IconData,
              color: AppTheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  facility['title']!,
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  facility['desc']!,
                  style: GoogleFonts.lato(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Team Summary Section ───────────────────────────────────────────────────────
class _TeamSummarySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      color: AppTheme.background,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 72 : 48,
      ),
      child: Column(
        children: [
          _AboutSectionHeader(
            tag: 'Tim Kami',
            title: 'Dokter-Dokter\nBerpengalaman Kami',
            subtitle:
                'Enam dokter spesialis dengan latar belakang pendidikan terbaik '
                'dan pengalaman bertahun-tahun siap melayani Anda.',
          ),
          const SizedBox(height: 48),
          isWide
              ? Row(
                  children: DummyData.doctors
                      .map((doc) =>
                          Expanded(child: _DoctorMiniCard(doctor: doc)))
                      .toList(),
                )
              // PERBAIKAN 3: Memastikan card dokter punya cukup tinggi
              : GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 190, // Tinggi dipatok 190px agar avatar dan nama muat
                  ),
                  children: DummyData.doctors
                      .map((doc) => _DoctorMiniCard(doctor: doc))
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _DoctorMiniCard extends StatefulWidget {
  final dynamic doctor;
  const _DoctorMiniCard({required this.doctor});

  @override
  State<_DoctorMiniCard> createState() => _DoctorMiniCardState();
}

class _DoctorMiniCardState extends State<_DoctorMiniCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final doc = widget.doctor;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _hovered ? doc.avatarColor : AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered ? doc.avatarColor : AppTheme.divider,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? doc.avatarColor.withOpacity(0.25)
                  : AppTheme.cardShadow,
              blurRadius: _hovered ? 18 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _hovered
                    ? Colors.white.withOpacity(0.25)
                    : doc.avatarColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text(
                  doc.initials,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _hovered ? Colors.white : doc.avatarColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              doc.fullName,
              style: GoogleFonts.lato(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _hovered ? Colors.white : AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              doc.specialization,
              style: GoogleFonts.lato(
                fontSize: 10,
                color: _hovered
                    ? Colors.white.withOpacity(0.8)
                    : AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Contact Section ────────────────────────────────────────────────────────────
class _ContactSection extends StatelessWidget {
  static const _contactItems = [
    {
      'icon': Icons.location_on_rounded,
      'title': 'Alamat Klinik',
      'value':
          'Jl. Kesehatan No. 88, Kel. Sehat,\nKec. Bersih, Jakarta Selatan 12345',
      'color': AppTheme.avatarTeal,
    },
    {
      'icon': Icons.phone_rounded,
      'title': 'Telepon',
      'value': '+62 21-8888-9999',
      'color': AppTheme.avatarBlue,
    },
    {
      'icon': Icons.chat_rounded,
      'title': 'WhatsApp',
      'value': '+62 812-3456-7890',
      'color': AppTheme.avatarGreen,
    },
    {
      'icon': Icons.email_rounded,
      'title': 'Email',
      'value': 'info@klinikdentalsehat.id',
      'color': AppTheme.avatarPurple,
    },
    {
      'icon': Icons.photo_camera_rounded,
      'title': 'Instagram',
      'value': '@klinikdentalsehat',
      'color': AppTheme.avatarRose,
    },
    {
      'icon': Icons.access_time_rounded,
      'title': 'Jam Buka',
      'value': 'Sel–Kam & Sab–Min\n08:00–18:00 WIB',
      'color': AppTheme.avatarGold,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    final isMedium = MediaQuery.of(context).size.width > 1100;

    return Container(
      color: AppTheme.primaryDark,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 72 : 48,
      ),
      child: Column(
        children: [
          Text(
            'Hubungi Kami',
            style: GoogleFonts.playfairDisplay(
              fontSize: isWide ? 36 : 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Kami siap membantu Anda — jangan ragu untuk menghubungi kami',
            style: GoogleFonts.lato(
              fontSize: 15,
              color: Colors.white60,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          // PERBAIKAN 4: GridView dengan mainAxisExtent untuk kontak
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMedium ? 3 : (isWide ? 2 : 1),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              mainAxisExtent: 120, // Dipatok di 120px untuk mencegah teks kontak (seperti alamat) terpotong
            ),
            children:
                _contactItems.map((item) => _ContactCard(item: item)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _ContactCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final color = item['color'] as Color;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(item['icon'] as IconData, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item['title'] as String,
                  style: GoogleFonts.lato(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white38,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item['value'] as String,
                  style: GoogleFonts.lato(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Map Placeholder Section ────────────────────────────────────────────────────
class _MapPlaceholderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      color: AppTheme.background,
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 80 : 24,
        vertical: isWide ? 64 : 40,
      ),
      child: Column(
        children: [
          _AboutSectionHeader(
            tag: 'Lokasi',
            title: 'Temukan Kami\ndi Jakarta Selatan',
            subtitle: DummyData.clinicAddress,
          ),
          const SizedBox(height: 40),
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme.surfaceVariant,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.divider, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryVeryLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.map_rounded,
                    size: 36,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Peta Lokasi',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  DummyData.clinicAddress,
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.directions_rounded,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Buka di Google Maps',
                        style: GoogleFonts.lato(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared Section Header ──────────────────────────────────────────────────────
class _AboutSectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String subtitle;

  const _AboutSectionHeader({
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
            border: Border.all(
              color: AppTheme.primaryLight.withOpacity(0.4),
            ),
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
          constraints: const BoxConstraints(maxWidth: 560),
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