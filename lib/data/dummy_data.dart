import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';

class DummyData {
  // ── 6 Dokter Gigi ──────────────────────────────────────────────────────────
  // Aturan: Klinik TUTUP Senin (1) dan Jumat (5).
  // Dokter hanya dijadwalkan pada: Selasa(2), Rabu(3), Kamis(4), Sabtu(6), Minggu(7).
  static const List<Doctor> doctors = [
    Doctor(
      id: 'doc_001',
      name: 'Andi Pratama Susilo',
      title: 'drg.',
      specialization: 'Spesialis Ortodonti',
      workDays: [2, 3, 4], // Selasa, Rabu, Kamis
      workHoursStart: '08:00',
      workHoursEnd: '16:00',
      description:
          'Berpengalaman lebih dari 12 tahun dalam bidang ortodonti modern, '
          'khususnya pemasangan kawat gigi metal, self-ligating, dan clear aligner. '
          'Dipercaya oleh lebih dari 3.000 pasien.',
      avatarColor: AppTheme.avatarTeal,
      education: 'Universitas Indonesia – Sp.Ort (2011)',
      experience: '12+ tahun',
    ),
    Doctor(
      id: 'doc_002',
      name: 'Sari Dewi Rahayu',
      title: 'drg.',
      specialization: 'Spesialis Bedah Mulut',
      workDays: [2, 4, 6], // Selasa, Kamis, Sabtu
      workHoursStart: '09:00',
      workHoursEnd: '17:00',
      description:
          'Ahli bedah mulut dengan keahlian dalam pencabutan gigi bungsu impaksi, '
          'pemasangan implant gigi, koreksi rahang, dan penanganan trauma gigi-mulut. '
          'Lulusan terbaik angkatannya.',
      avatarColor: AppTheme.avatarPurple,
      education: 'Universitas Gadjah Mada – Sp.BM (2013)',
      experience: '10+ tahun',
    ),
    Doctor(
      id: 'doc_003',
      name: 'Budi Santoso Wibowo',
      title: 'drg.',
      specialization: 'Spesialis Konservasi Gigi',
      workDays: [3, 6, 7], // Rabu, Sabtu, Minggu
      workHoursStart: '10:00',
      workHoursEnd: '18:00',
      description:
          'Spesialis perawatan saluran akar (endodontik), penambalan estetis komposit, '
          'dan restorasi mahkota porselen. Fokus pada pelestarian gigi alami pasien '
          'dengan pendekatan minim invasif.',
      avatarColor: AppTheme.avatarGold,
      education: 'Universitas Airlangga – Sp.KG (2014)',
      experience: '9+ tahun',
    ),
    Doctor(
      id: 'doc_004',
      name: 'Lestari Ayu Wulandari',
      title: 'drg.',
      specialization: 'Spesialis Periodonti',
      workDays: [2, 3, 6], // Selasa, Rabu, Sabtu
      workHoursStart: '08:00',
      workHoursEnd: '15:00',
      description:
          'Menangani penyakit gusi, gingivitis, periodontitis, scaling profesional, '
          'dan bedah periodontal. Berkomitmen pada edukasi pasien untuk menjaga '
          'kesehatan jaringan pendukung gigi secara menyeluruh.',
      avatarColor: AppTheme.avatarBlue,
      education: 'Universitas Padjadjaran – Sp.Perio (2012)',
      experience: '11+ tahun',
    ),
    Doctor(
      id: 'doc_005',
      name: 'Hendra Wijaya Putra',
      title: 'drg.',
      specialization: 'Spesialis Prostodonti',
      workDays: [3, 4, 7], // Rabu, Kamis, Minggu
      workHoursStart: '09:00',
      workHoursEnd: '16:00',
      description:
          'Spesialis pembuatan gigi tiruan lepasan dan cekat, mahkota gigi porselen, '
          'jembatan gigi, dan veneer estetika. Dikenal dengan pendekatan smile design '
          'yang personal dan natural untuk setiap pasien.',
      avatarColor: AppTheme.avatarRose,
      education: 'Universitas Hasanuddin – Sp.Pros (2015)',
      experience: '8+ tahun',
    ),
    Doctor(
      id: 'doc_006',
      name: 'Citra Kusuma Ningrum',
      title: 'drg.',
      specialization: 'Dokter Gigi Umum',
      workDays: [2, 3, 4, 6], // Selasa, Rabu, Kamis, Sabtu
      workHoursStart: '08:00',
      workHoursEnd: '17:00',
      description:
          'Melayani pemeriksaan gigi rutin, pembersihan karang gigi, penambalan, '
          'pencabutan gigi, dan konsultasi kesehatan mulut secara umum. '
          'Ramah dan sabar, terutama dalam menangani pasien anak-anak.',
      avatarColor: AppTheme.avatarGreen,
      education: 'Universitas Diponegoro – drg. (2016)',
      experience: '7+ tahun',
    ),
  ];

  // ── Informasi Klinik ───────────────────────────────────────────────────────
  static const String clinicName = 'Klinik Dental Sehat';
  static const String clinicTagline =
      'Senyum Sehat, Hidup Bahagia';
  static const String clinicAddress =
      'Jl. Kesehatan No. 88, Kel. Sehat, Kec. Bersih,\nJakarta Selatan 12345';
  static const String clinicPhone = '+62 21-8888-9999';
  static const String clinicWhatsApp = '+62 812-3456-7890';
  static const String clinicEmail = 'info@klinikdentalsehat.id';
  static const String clinicInstagram = '@klinikdentalsehat';
  static const String clinicEstablished = '2012';
  static const String clinicDescription =
      'Klinik Dental Sehat adalah klinik gigi modern yang berdiri sejak tahun 2012 '
      'di Jakarta Selatan. Kami hadir dengan misi menyediakan layanan kesehatan gigi '
      'berkualitas tinggi yang terjangkau, nyaman, dan menyenangkan bagi seluruh '
      'lapisan masyarakat. Dipercaya oleh lebih dari 5.000 pasien, kami terus '
      'berinovasi dengan teknologi terkini dan tenaga medis berpengalaman.';

  static const String clinicOperationalHours =
      'Selasa – Kamis: 08:00 – 18:00\n'
      'Sabtu – Minggu: 08:00 – 18:00\n'
      'Senin & Jumat: TUTUP';

  // ── Layanan Klinik ─────────────────────────────────────────────────────────
  static const List<Map<String, dynamic>> services = [
    {
      'icon': Icons.medical_services_rounded,
      'title': 'Pemeriksaan Rutin',
      'description':
          'Pemeriksaan gigi berkala untuk deteksi dini masalah dan menjaga kesehatan mulut optimal.',
      'color': AppTheme.avatarTeal,
    },
    {
      'icon': Icons.cleaning_services_rounded,
      'title': 'Scaling & Polishing',
      'description':
          'Pembersihan karang gigi profesional untuk mencegah penyakit gusi dan menjaga gigi bersih.',
      'color': AppTheme.avatarBlue,
    },
    {
      'icon': Icons.auto_fix_high_rounded,
      'title': 'Perawatan Ortodonti',
      'description':
          'Pemasangan kawat gigi dan clear aligner untuk merapikan susunan gigi secara efektif.',
      'color': AppTheme.avatarPurple,
    },
    {
      'icon': Icons.sentiment_very_satisfied_rounded,
      'title': 'Estetika Gigi',
      'description':
          'Pemutihan gigi, veneer, dan smile design untuk tampilan senyum lebih cerah dan percaya diri.',
      'color': AppTheme.avatarGold,
    },
    {
      'icon': Icons.healing_rounded,
      'title': 'Bedah Mulut',
      'description':
          'Pencabutan gigi impaksi, pemasangan implant, dan prosedur bedah mulut oleh spesialis.',
      'color': AppTheme.avatarRose,
    },
    {
      'icon': Icons.settings_rounded,
      'title': 'Gigi Tiruan',
      'description':
          'Pembuatan gigi palsu, mahkota porselen, jembatan gigi, dan restorasi estetis modern.',
      'color': AppTheme.avatarGreen,
    },
  ];

  // ── Keunggulan Klinik ──────────────────────────────────────────────────────
  static const List<Map<String, dynamic>> advantages = [
    {
      'icon': Icons.verified_rounded,
      'title': 'Dokter Bersertifikat',
      'description':
          'Seluruh dokter kami memiliki sertifikasi resmi dari Konsil Kedokteran Gigi Indonesia.',
    },
    {
      'icon': Icons.biotech_rounded,
      'title': 'Peralatan Modern',
      'description':
          'Menggunakan teknologi digital terkini seperti digital X-Ray, intraoral scanner, dan CAD/CAM.',
    },
    {
      'icon': Icons.local_hospital_rounded,
      'title': 'Sterilisasi Terjamin',
      'description':
          'Prosedur sterilisasi alat berstandar internasional untuk menjamin keamanan setiap pasien.',
    },
    {
      'icon': Icons.support_agent_rounded,
      'title': 'Konsultasi Gratis',
      'description':
          'Layanan konsultasi awal gratis sebelum tindakan untuk mendiskusikan kebutuhan Anda.',
    },
  ];
}