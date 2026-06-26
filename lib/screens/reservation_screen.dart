import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data/dummy_data.dart';
import '../models/doctor.dart';
import '../theme/app_theme.dart';
import '../utils/user_provider.dart';

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  Doctor? _selectedDoctor;
  DateTime? _selectedDate;
  String? _selectedSession;
  bool _isSubmitted = false;
  bool _isLoading = false;
  bool _autoFilled = false;

  static const _sessions = [
    'Pagi (08:00–11:00)',
    'Siang (11:00–14:00)',
    'Sore (14:00–18:00)',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tryAutoFill();
  }

  void _tryAutoFill() {
    if (_autoFilled) return;
    final user = UserProvider.of(context)?.currentUser;
    if (user != null) {
      _nameCtrl.text = user.name;
      _phoneCtrl.text = user.phone;
      _autoFilled = true;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final firstDate = now.add(const Duration(days: 1));
    final lastDate = now.add(const Duration(days: 90));

    // Gunakan isAvailableOnDay() dari model Doctor
    bool isSelectable(DateTime date) {
      if (_selectedDoctor != null) {
        return _selectedDoctor!.isAvailableOnDay(date.weekday);
      }
      // Belum pilih dokter → hanya blokir hari tutup klinik
      return date.weekday != DateTime.monday && date.weekday != DateTime.friday;
    }

    // Cari initial date yang valid
    DateTime initial = firstDate;
    while (!isSelectable(initial)) {
      initial = initial.add(const Duration(days: 1));
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
      locale: const Locale('id', 'ID'),
      helpText: 'Pilih Tanggal Kunjungan',
      cancelText: 'Batal',
      confirmText: 'Pilih',
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppTheme.primary,
            onPrimary: Colors.white,
            onSurface: AppTheme.textPrimary,
            surface: AppTheme.surface,
          ),
        ),
        child: child!,
      ),
      selectableDayPredicate: isSelectable,
    );

    if (picked == null) return;
    setState(() => _selectedDate = picked);
  }

  void _showSnackbar(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(
              isError
                  ? Icons.warning_amber_rounded
                  : Icons.check_circle_outline_rounded,
              color: Colors.white,
              size: 20),
          const SizedBox(width: 10),
          Expanded(
              child: Text(msg,
                  style: GoogleFonts.lato(fontSize: 14, color: Colors.white))),
        ]),
        backgroundColor: isError ? AppTheme.error : AppTheme.success,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  Future<void> _submit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    if (_selectedDate == null) {
      _showSnackbar('Silakan pilih tanggal kunjungan.', isError: true);
      return;
    }
    if (_selectedDoctor == null) {
      _showSnackbar('Silakan pilih dokter.', isError: true);
      return;
    }
    if (_selectedSession == null) {
      _showSnackbar('Silakan pilih sesi kunjungan.', isError: true);
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted)
      setState(() {
        _isLoading = false;
        _isSubmitted = true;
      });
  }

  void _reset() {
    final user = UserProvider.of(context)?.currentUser;
    setState(() {
      _isSubmitted = false;
      _selectedDoctor = null;
      _selectedDate = null;
      _selectedSession = null;
      _nameCtrl.text = user?.name ?? '';
      _phoneCtrl.text = user?.phone ?? '';
      _notesCtrl.clear();
      _formKey.currentState?.reset();
      _autoFilled = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isSubmitted) return _SuccessScreen(onReset: _reset);
    final isWide = MediaQuery.of(context).size.width > 900;
    final user = UserProvider.of(context)?.currentUser;

    // TAMBAHAN: Dibungkus dengan SingleChildScrollView agar tidak overflow
    return SingleChildScrollView(
      child: Column(
        children: [
          _ReservationHeader(),
          // Auto-fill notice
          if (user != null)
            Container(
              width: double.infinity,
              color: AppTheme.primaryVeryLight,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.auto_fix_high_rounded,
                      size: 15, color: AppTheme.primary),
                  const SizedBox(width: 8),
                  Flexible(
                      child: Text(
                    'Data nama dan nomor HP telah diisi otomatis dari profil akun Anda.',
                    style: GoogleFonts.lato(
                        fontSize: 12,
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  )),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: isWide ? 80 : 20, vertical: isWide ? 56 : 32),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: _buildForm()),
                      const SizedBox(width: 36),
                      Expanded(flex: 2, child: _ReservationSidebar()),
                    ],
                  )
                : Column(children: [
                    _buildForm(),
                    const SizedBox(height: 32),
                    _ReservationSidebar(),
                  ]),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
              color: AppTheme.cardShadow, blurRadius: 24, offset: Offset(0, 8))
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Row(children: [
              Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: AppTheme.primaryVeryLight,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.edit_calendar_rounded,
                      color: AppTheme.primary, size: 20)),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('Formulir Reservasi',
                        style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary)),
                    Text('Semua bidang bertanda * wajib diisi',
                        style: GoogleFonts.lato(
                            fontSize: 12, color: AppTheme.textSecondary)),
                  ])),
            ]),
            const SizedBox(height: 24),
            const Divider(color: AppTheme.divider),
            const SizedBox(height: 24),

            // ── Section 1: Data Pasien ─────────────────────────────────────
            _SectionTitle(number: '1', title: 'Data Pasien'),
            const SizedBox(height: 16),

            _Label('Nama Lengkap *'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.words,
              style:
                  GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
              decoration: const InputDecoration(
                  hintText: 'Masukkan nama lengkap Anda',
                  prefixIcon: Icon(Icons.person_outline_rounded,
                      color: AppTheme.textLight, size: 20)),
              validator: (v) {
                if (v == null || v.trim().isEmpty)
                  return 'Nama tidak boleh kosong';
                if (v.trim().length < 3) return 'Nama minimal 3 karakter';
                return null;
              },
            ),
            const SizedBox(height: 14),

            _Label('Nomor HP / WhatsApp *'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9\-+\s()]'))
              ],
              style:
                  GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
              decoration: const InputDecoration(
                  hintText: 'Contoh: 0812-3456-7890',
                  prefixIcon: Icon(Icons.phone_outlined,
                      color: AppTheme.textLight, size: 20)),
              validator: (v) {
                if (v == null || v.trim().isEmpty)
                  return 'Nomor HP tidak boleh kosong';
                final d = v.replaceAll(RegExp(r'\D'), '');
                if (d.length < 9) return 'Nomor HP tidak valid';
                return null;
              },
            ),
            const SizedBox(height: 26),

            // ── Section 2: Jadwal ──────────────────────────────────────────
            _SectionTitle(number: '2', title: 'Jadwal Kunjungan'),
            const SizedBox(height: 16),

            _Label('Pilih Dokter *'),
            const SizedBox(height: 8),
            DropdownButtonFormField<Doctor>(
              value: _selectedDoctor,
              isDense: false,
              decoration: const InputDecoration(
                  hintText: 'Pilih dokter yang ingin dikonsultasi',
                  prefixIcon: Icon(Icons.medical_services_outlined,
                      color: AppTheme.textLight, size: 20)),
              isExpanded: true,
              itemHeight: null,
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppTheme.textSecondary),
              dropdownColor: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              items: DummyData.doctors.map((doc) {
                return DropdownMenuItem<Doctor>(
                  value: doc,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                              color: doc.avatarColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8)),
                          child: Center(
                              child: Text(doc.initials,
                                  style: GoogleFonts.lato(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: doc.avatarColor)))),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                            Text(doc.fullName,
                                style: GoogleFonts.lato(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.textPrimary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 2),
                            Text(doc.specialization,
                                style: GoogleFonts.lato(
                                    fontSize: 11,
                                    color: AppTheme.textSecondary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          ])),
                    ]),
                  ),
                );
              }).toList(),
              onChanged: (d) => setState(() {
                _selectedDoctor = d;
                _selectedDate = null; // reset karena jadwal dokter berbeda
              }),
              validator: (v) => v == null ? 'Silakan pilih dokter' : null,
            ),

            if (_selectedDoctor != null) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: _selectedDoctor!.avatarColor.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: _selectedDoctor!.avatarColor
                            .withValues(alpha: 0.25))),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline_rounded,
                          size: 15, color: _selectedDoctor!.avatarColor),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text(
                                '${_selectedDoctor!.fullName} — ${_selectedDoctor!.specialization}',
                                style: GoogleFonts.lato(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: _selectedDoctor!.avatarColor)),
                            const SizedBox(height: 2),
                            Text(
                                'Jadwal: ${_selectedDoctor!.workDaysString}  ·  ${_selectedDoctor!.workHours}',
                                style: GoogleFonts.lato(
                                    fontSize: 11,
                                    color: AppTheme.textSecondary,
                                    height: 1.5)),
                          ])),
                    ]),
              ),
            ],

            const SizedBox(height: 14),
            _Label('Tanggal Kunjungan *'),
            const SizedBox(height: 8),
            _DateField(selectedDate: _selectedDate, onTap: _pickDate),
            const SizedBox(height: 8),
            // Ganti widget Container warning statis dengan ini:
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                  color: AppTheme.warningLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: AppTheme.warning.withValues(alpha: 0.35))),
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.error_outline_rounded,
                    size: 15, color: AppTheme.warning),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(
                        _selectedDoctor != null
                            ? 'Dr. ${_selectedDoctor!.name} hanya praktik pada: ${_selectedDoctor!.workDaysString}.'
                            : 'Hari Senin dan Jumat tidak bisa dipilih — klinik tutup.',
                        style: GoogleFonts.lato(
                            fontSize: 12,
                            color: AppTheme.warning,
                            height: 1.5,
                            fontWeight: FontWeight.w500))),
              ]),
            ),
            const SizedBox(height: 14),

            _Label('Sesi Kunjungan *'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedSession,
              decoration: const InputDecoration(
                  hintText: 'Pilih sesi kunjungan',
                  prefixIcon: Icon(Icons.schedule_rounded,
                      color: AppTheme.textLight, size: 20)),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppTheme.textSecondary),
              dropdownColor: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              items: _sessions
                  .map((s) => DropdownMenuItem<String>(
                        value: s,
                        child: Text(s,
                            style: GoogleFonts.lato(
                                fontSize: 14, color: AppTheme.textPrimary)),
                      ))
                  .toList(),
              onChanged: (s) => setState(() => _selectedSession = s),
              validator: (v) => v == null ? 'Silakan pilih sesi' : null,
            ),
            const SizedBox(height: 26),

            // ── Section 3: Catatan ─────────────────────────────────────────
            _SectionTitle(number: '3', title: 'Catatan Tambahan (Opsional)'),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesCtrl,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              style:
                  GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
              decoration: const InputDecoration(
                  hintText:
                      'Contoh: Keluhan sakit gigi, riwayat alergi obat, dsb.',
                  prefixIcon: Icon(Icons.notes_rounded,
                      color: AppTheme.textLight, size: 20),
                  alignLabelWithHint: true),
            ),
            const SizedBox(height: 28),

            // Submit
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        AppTheme.primary.withValues(alpha: 0.6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0),
                child: _isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: Colors.white))
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                            const Icon(Icons.check_circle_outline_rounded,
                                size: 20),
                            const SizedBox(width: 10),
                            Text('Konfirmasi Reservasi',
                                style: GoogleFonts.lato(
                                    fontSize: 16, fontWeight: FontWeight.w700)),
                          ]),
              ),
            ),
            const SizedBox(height: 12),
            Center(
                child: Text(
                    'Dengan mengklik tombol di atas, Anda menyetujui syarat dan ketentuan klinik kami.',
                    style: GoogleFonts.lato(
                        fontSize: 12, color: AppTheme.textLight, height: 1.5),
                    textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────────
class _ReservationHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFF4F1EC), Color(0xFFEAF4F3)])),
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: isWide ? 56 : 40),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.home_rounded, size: 14, color: AppTheme.textLight),
          const SizedBox(width: 6),
          Text('/',
              style: GoogleFonts.lato(fontSize: 13, color: AppTheme.textLight)),
          const SizedBox(width: 6),
          Text('Reservasi',
              style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 20),
        Text('Buat Reservasi',
            style: GoogleFonts.playfairDisplay(
                fontSize: isWide ? 44 : 32,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
                letterSpacing: -1.0,
                height: 1.15)),
        const SizedBox(height: 12),
        ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
                'Isi formulir reservasi di bawah ini. Pastikan memilih tanggal '
                'selain hari Senin dan Jumat karena klinik tutup pada hari tersebut.',
                style: GoogleFonts.lato(
                    fontSize: isWide ? 16 : 14,
                    color: AppTheme.textSecondary,
                    height: 1.7))),
      ]),
    );
  }
}

// ── Date Field ─────────────────────────────────────────────────────────────────
class _DateField extends StatefulWidget {
  final DateTime? selectedDate;
  final VoidCallback onTap;
  const _DateField({required this.selectedDate, required this.onTap});

  @override
  State<_DateField> createState() => _DateFieldState();
}

class _DateFieldState extends State<_DateField> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final hasDate = widget.selectedDate != null;
    final dateStr = hasDate
        ? DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(widget.selectedDate!)
        : null;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color:
                      _hovered || hasDate ? AppTheme.primary : AppTheme.divider,
                  width: _hovered || hasDate ? 2 : 1.5)),
          child: Row(children: [
            Icon(Icons.calendar_today_rounded,
                size: 20,
                color: hasDate ? AppTheme.primary : AppTheme.textLight),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  if (hasDate)
                    Text('Tanggal Terpilih',
                        style: GoogleFonts.lato(
                            fontSize: 10,
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3)),
                  Text(hasDate ? dateStr! : 'Klik untuk memilih tanggal',
                      style: GoogleFonts.lato(
                          fontSize: 15,
                          color: hasDate
                              ? AppTheme.textPrimary
                              : AppTheme.textLight,
                          fontWeight:
                              hasDate ? FontWeight.w600 : FontWeight.w400)),
                ])),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 13, color: AppTheme.textLight),
          ]),
        ),
      ),
    );
  }
}

// ── Sidebar ────────────────────────────────────────────────────────────────────
class _ReservationSidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      _SideCard(
        title: 'Cara Reservasi',
        icon: Icons.help_outline_rounded,
        color: AppTheme.primary,
        child: Column(children: const [
          _Step(n: '1', text: 'Isi nama lengkap dan nomor HP'),
          _Step(n: '2', text: 'Pilih dokter yang ingin dikonsultasi'),
          _Step(n: '3', text: 'Pilih tanggal (bukan Senin/Jumat) dan sesi'),
          _Step(n: '4', text: 'Klik "Konfirmasi Reservasi"'),
          _Step(n: '5', text: 'Tim kami menghubungi via WhatsApp'),
        ]),
      ),
      const SizedBox(height: 20),
      _SideCard(
        title: 'Butuh Bantuan?',
        icon: Icons.support_agent_rounded,
        color: AppTheme.avatarBlue,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Hubungi kami:',
              style: GoogleFonts.lato(
                  fontSize: 13, color: AppTheme.textSecondary, height: 1.6)),
          const SizedBox(height: 12),
          _CRow(icon: Icons.phone_rounded, text: DummyData.clinicPhone),
          const SizedBox(height: 8),
          _CRow(icon: Icons.chat_rounded, text: DummyData.clinicWhatsApp),
          const SizedBox(height: 8),
          _CRow(icon: Icons.email_rounded, text: DummyData.clinicEmail),
        ]),
      ),
      const SizedBox(height: 20),
      _SideCard(
        title: 'Hari Operasional',
        icon: Icons.schedule_rounded,
        color: AppTheme.success,
        child: Column(children: [
          _ORow('Selasa', '08:00–18:00', open: true),
          _ORow('Rabu', '08:00–18:00', open: true),
          _ORow('Kamis', '08:00–18:00', open: true),
          _ORow('Sabtu', '08:00–18:00', open: true),
          _ORow('Minggu', '08:00–18:00', open: true),
          const Divider(height: 16),
          _ORow('Senin', 'TUTUP', open: false),
          _ORow('Jumat', 'TUTUP', open: false),
        ]),
      ),
    ]);
  }
}

class _SideCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Widget child;
  const _SideCard(
      {required this.title,
      required this.icon,
      required this.color,
      required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.divider),
          boxShadow: const [
            BoxShadow(
                color: AppTheme.cardShadow,
                blurRadius: 12,
                offset: Offset(0, 4))
          ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 17, color: color)),
          const SizedBox(width: 12),
          Expanded(
              child: Text(title,
                  style: GoogleFonts.playfairDisplay(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary))),
        ]),
        const SizedBox(height: 16),
        const Divider(color: AppTheme.divider, height: 1),
        const SizedBox(height: 14),
        child,
      ]),
    );
  }
}

class _Step extends StatelessWidget {
  final String n, text;
  const _Step({required this.n, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
                color: AppTheme.primary, shape: BoxShape.circle),
            child: Center(
                child: Text(n,
                    style: GoogleFonts.lato(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)))),
        const SizedBox(width: 10),
        Expanded(
            child: Text(text,
                style: GoogleFonts.lato(
                    fontSize: 13, color: AppTheme.textSecondary, height: 1.5))),
      ]),
    );
  }
}

class _CRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _CRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 15, color: AppTheme.primary),
      const SizedBox(width: 10),
      Expanded(
          child: Text(text,
              style: GoogleFonts.lato(
                  fontSize: 13,
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w500))),
    ]);
  }
}

class _ORow extends StatelessWidget {
  final String day, hours;
  final bool open;
  const _ORow(this.day, this.hours, {required this.open});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(day,
            style:
                GoogleFonts.lato(fontSize: 13, color: AppTheme.textSecondary)),
        Text(hours,
            style: GoogleFonts.lato(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: open ? AppTheme.success : AppTheme.error)),
      ]),
    );
  }
}

// ── Helpers ────────────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String number, title;
  const _SectionTitle({required this.number, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
          width: 26,
          height: 26,
          decoration: const BoxDecoration(
              color: AppTheme.primary, shape: BoxShape.circle),
          child: Center(
              child: Text(number,
                  style: GoogleFonts.lato(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)))),
      const SizedBox(width: 12),
      Text(title,
          style: GoogleFonts.lato(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary)),
    ]);
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: GoogleFonts.lato(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary));
  }
}

// ── Success Screen ─────────────────────────────────────────────────────────────
class _SuccessScreen extends StatelessWidget {
  final VoidCallback onReset;
  const _SuccessScreen({required this.onReset});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: isWide ? 80 : 24, vertical: isWide ? 80 : 48),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Container(
            padding: EdgeInsets.all(isWide ? 48 : 28),
            decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppTheme.divider),
                boxShadow: const [
                  BoxShadow(
                      color: AppTheme.cardShadow,
                      blurRadius: 32,
                      offset: Offset(0, 12))
                ]),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [AppTheme.primary, AppTheme.primaryLight],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8))
                      ]),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 48)),
              const SizedBox(height: 24),
              Text('Reservasi Berhasil!',
                  style: GoogleFonts.playfairDisplay(
                      fontSize: isWide ? 28 : 24,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary),
                  textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Text(
                  'Tim kami akan segera menghubungi Anda melalui WhatsApp '
                  'untuk konfirmasi jadwal kunjungan.',
                  style: GoogleFonts.lato(
                      fontSize: 15, color: AppTheme.textSecondary, height: 1.7),
                  textAlign: TextAlign.center),
              const SizedBox(height: 28),
              Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                      color: AppTheme.primaryVeryLight,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: AppTheme.primaryLight.withValues(alpha: 0.4))),
                  child: Column(children: [
                    _SRow(
                        icon: Icons.access_time_rounded,
                        text: 'Konfirmasi dalam 1 x 24 jam'),
                    const SizedBox(height: 10),
                    _SRow(
                        icon: Icons.chat_rounded,
                        text: 'Dihubungi via ${DummyData.clinicWhatsApp}'),
                    const SizedBox(height: 10),
                    _SRow(
                        icon: Icons.cancel_outlined,
                        text: 'Pembatalan minimal 1 hari sebelum kunjungan'),
                  ])),
              const SizedBox(height: 28),
              SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: onReset,
                    icon:
                        const Icon(Icons.add_circle_outline_rounded, size: 18),
                    label: const Text('Buat Reservasi Lagi'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14))),
                  )),
            ]),
          ),
        ),
      ),
    );
  }
}

class _SRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _SRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 15, color: AppTheme.primary),
      const SizedBox(width: 12),
      Expanded(
          child: Text(text,
              style: GoogleFonts.lato(
                  fontSize: 13, color: AppTheme.textSecondary, height: 1.5))),
    ]);
  }
}
