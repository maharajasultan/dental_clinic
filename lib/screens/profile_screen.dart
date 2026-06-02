import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/user_model.dart';
import '../theme/app_theme.dart';
import '../utils/user_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;
  bool _isLoading = false;
  bool _showPass = false;
  bool _showNewPass = false;

  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _currentPassCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _currentPassCtrl.dispose();
    _newPassCtrl.dispose();
    super.dispose();
  }

  void _startEditing(UserModel user) {
    _nameCtrl.text = user.name;
    _emailCtrl.text = user.email;
    _phoneCtrl.text = user.phone;
    _addressCtrl.text = user.address;
    _currentPassCtrl.clear();
    _newPassCtrl.clear();
    setState(() => _isEditing = true);
  }

  void _cancelEditing() {
    setState(() => _isEditing = false);
    _formKey.currentState?.reset();
  }

  Future<void> _saveProfile(UserModel currentUser) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    // Jika ingin ganti password, validasi password lama
    if (_newPassCtrl.text.isNotEmpty) {
      if (_currentPassCtrl.text != currentUser.password) {
        _showSnackbar('Password saat ini salah.', isError: true);
        return;
      }
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    final updated = currentUser.copyWith(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      password: _newPassCtrl.text.isNotEmpty ? _newPassCtrl.text : null,
    );

    UserProvider.of(context)?.onUpdateProfile(updated);
    setState(() {
      _isLoading = false;
      _isEditing = false;
    });
    _showSnackbar('Profil berhasil diperbarui!', isError: false);
  }

  void _showSnackbar(String msg, {required bool isError}) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(
              isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_outline_rounded,
              color: Colors.white,
              size: 18),
          const SizedBox(width: 10),
          Expanded(
              child: Text(msg,
                  style: GoogleFonts.lato(fontSize: 14, color: Colors.white))),
        ]),
        backgroundColor: isError ? AppTheme.error : AppTheme.success,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = UserProvider.of(context);
    final user = provider?.currentUser;

    if (user == null) {
      return Center(
        child: Text('Tidak ada data pengguna.',
            style:
                GoogleFonts.lato(fontSize: 16, color: AppTheme.textSecondary)),
      );
    }

    final isWide = MediaQuery.of(context).size.width > 768;

    // ✅ FIX 3: Wrap dengan SingleChildScrollView di sini
    return SingleChildScrollView(
      child: Column(
        children: [
          _ProfileHeader(user: user),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: isWide ? 80 : 20, vertical: isWide ? 48 : 28),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          flex: 2,
                          child: _ProfileCard(
                              user: user,
                              onEdit: () => _startEditing(user),
                              onLogout: () => provider?.onLogout())),
                      const SizedBox(width: 32),
                      Expanded(
                          flex: 3,
                          child: _isEditing
                              ? _EditForm(
                                  formKey: _formKey,
                                  user: user,
                                  nameCtrl: _nameCtrl,
                                  emailCtrl: _emailCtrl,
                                  phoneCtrl: _phoneCtrl,
                                  addressCtrl: _addressCtrl,
                                  currentPassCtrl: _currentPassCtrl,
                                  newPassCtrl: _newPassCtrl,
                                  showPass: _showPass,
                                  showNewPass: _showNewPass,
                                  isLoading: _isLoading,
                                  onTogglePass: () =>
                                      setState(() => _showPass = !_showPass),
                                  onToggleNewPass: () => setState(
                                      () => _showNewPass = !_showNewPass),
                                  onSave: () => _saveProfile(user),
                                  onCancel: _cancelEditing,
                                )
                              : _InfoCard(
                                  user: user,
                                  onEdit: () => _startEditing(user))),
                    ],
                  )
                : Column(
                    children: [
                      _ProfileCard(
                          user: user,
                          onEdit: () => _startEditing(user),
                          onLogout: () => provider?.onLogout()),
                      const SizedBox(height: 24),
                      _isEditing
                          ? _EditForm(
                              formKey: _formKey,
                              user: user,
                              nameCtrl: _nameCtrl,
                              emailCtrl: _emailCtrl,
                              phoneCtrl: _phoneCtrl,
                              addressCtrl: _addressCtrl,
                              currentPassCtrl: _currentPassCtrl,
                              newPassCtrl: _newPassCtrl,
                              showPass: _showPass,
                              showNewPass: _showNewPass,
                              isLoading: _isLoading,
                              onTogglePass: () =>
                                  setState(() => _showPass = !_showPass),
                              onToggleNewPass: () =>
                                  setState(() => _showNewPass = !_showNewPass),
                              onSave: () => _saveProfile(user),
                              onCancel: _cancelEditing,
                            )
                          : _InfoCard(
                              user: user, onEdit: () => _startEditing(user)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Header ─────────────────────────────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  final UserModel user;
  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF004D40), Color(0xFF00695C), Color(0xFF00897B)],
        ),
      ),
      padding: EdgeInsets.symmetric(
          horizontal: isWide ? 80 : 24, vertical: isWide ? 48 : 36),
      child: Row(
        children: [
          // Avatar
          Container(
            width: isWide ? 88 : 72,
            height: isWide ? 88 : 72,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5), width: 3),
            ),
            child: Center(
              child: Text(user.initials,
                  style: GoogleFonts.playfairDisplay(
                      fontSize: isWide ? 32 : 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name,
                    style: GoogleFonts.playfairDisplay(
                        fontSize: isWide ? 28 : 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.2)),
                const SizedBox(height: 6),
                Row(children: [
                  const Icon(Icons.email_outlined,
                      size: 14, color: Colors.white70),
                  const SizedBox(width: 6),
                  Flexible(
                      child: Text(user.email,
                          style: GoogleFonts.lato(
                              fontSize: 13, color: Colors.white70))),
                ]),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.access_time_rounded,
                      size: 14, color: Colors.white70),
                  const SizedBox(width: 6),
                  Text('Bergabung sejak ${_formatDate(user.registeredAt)}',
                      style: GoogleFonts.lato(
                          fontSize: 12, color: Colors.white60)),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ];
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }
}

// ── Profile Card (avatar + logout) ─────────────────────────────────────────────
class _ProfileCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onEdit;
  final VoidCallback onLogout;
  const _ProfileCard(
      {required this.user, required this.onEdit, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
              color: AppTheme.cardShadow, blurRadius: 16, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          // Big avatar
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [AppTheme.primary, AppTheme.primaryLight],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6))
              ],
            ),
            child: Center(
                child: Text(user.initials,
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Colors.white))),
          ),
          const SizedBox(height: 16),
          Text(user.name,
              style: GoogleFonts.playfairDisplay(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary),
              textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(user.email,
              style:
                  GoogleFonts.lato(fontSize: 13, color: AppTheme.textSecondary),
              textAlign: TextAlign.center),
          const SizedBox(height: 20),
          const Divider(color: AppTheme.divider),
          const SizedBox(height: 16),

          // Edit button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_rounded, size: 17),
              label: const Text('Edit Profil'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                  textStyle: GoogleFonts.lato(
                      fontSize: 14, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 10),

          // Logout button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () => _confirmLogout(context),
              icon: const Icon(Icons.logout_rounded, size: 17),
              label: const Text('Keluar'),
              style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.error,
                  side: const BorderSide(color: AppTheme.error, width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  textStyle: GoogleFonts.lato(
                      fontSize: 14, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Keluar',
            style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary)),
        content: Text('Apakah Anda yakin ingin keluar?',
            style:
                GoogleFonts.lato(fontSize: 15, color: AppTheme.textSecondary)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Batal',
                  style: GoogleFonts.lato(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary))),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                onLogout();
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.error,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 0),
              child: Text('Ya, Keluar',
                  style: GoogleFonts.lato(
                      fontSize: 14, fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }
}

// ── Info Card (read-only) ───────────────────────────────────────────────────────
class _InfoCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onEdit;
  const _InfoCard({required this.user, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
              color: AppTheme.cardShadow, blurRadius: 16, offset: Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                      color: AppTheme.primaryVeryLight,
                      borderRadius: BorderRadius.circular(11)),
                  child: const Icon(Icons.person_outline_rounded,
                      color: AppTheme.primary, size: 20)),
              const SizedBox(width: 14),
              Expanded(
                  child: Text('Data Diri',
                      style: GoogleFonts.playfairDisplay(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary))),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_rounded,
                    color: AppTheme.primary, size: 20),
                tooltip: 'Edit Profil',
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: AppTheme.divider),
          const SizedBox(height: 20),
          _InfoRow(
              icon: Icons.person_rounded,
              label: 'Nama Lengkap',
              value: user.name),
          const SizedBox(height: 16),
          _InfoRow(
              icon: Icons.email_rounded, label: 'Email', value: user.email),
          const SizedBox(height: 16),
          _InfoRow(
              icon: Icons.phone_rounded,
              label: 'Nomor HP / WhatsApp',
              value: user.phone),
          const SizedBox(height: 16),
          _InfoRow(
              icon: Icons.location_on_rounded,
              label: 'Alamat',
              value: user.address),
          const SizedBox(height: 16),
          _InfoRow(
              icon: Icons.lock_outline_rounded,
              label: 'Password',
              value: '•' * user.password.length.clamp(6, 12)),
          const SizedBox(height: 24),

          // Note
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: AppTheme.primaryVeryLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: AppTheme.primaryLight.withValues(alpha: 0.4))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.info_outline_rounded,
                  size: 16, color: AppTheme.primary),
              const SizedBox(width: 10),
              Expanded(
                  child: Text(
                      'Data nama dan nomor HP Anda akan otomatis diisi saat membuat reservasi.',
                      style: GoogleFonts.lato(
                          fontSize: 12, color: AppTheme.primary, height: 1.5))),
            ]),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, size: 17, color: AppTheme.primary)),
      const SizedBox(width: 14),
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: GoogleFonts.lato(
                fontSize: 11,
                color: AppTheme.textLight,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3)),
        const SizedBox(height: 3),
        Text(value,
            style: GoogleFonts.lato(
                fontSize: 14,
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w500,
                height: 1.4)),
      ])),
    ]);
  }
}

// ── Edit Form ──────────────────────────────────────────────────────────────────
class _EditForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final UserModel user;
  final TextEditingController nameCtrl,
      emailCtrl,
      phoneCtrl,
      addressCtrl,
      currentPassCtrl,
      newPassCtrl;
  final bool showPass, showNewPass, isLoading;
  final VoidCallback onTogglePass, onToggleNewPass, onSave, onCancel;

  const _EditForm({
    required this.formKey,
    required this.user,
    required this.nameCtrl,
    required this.emailCtrl,
    required this.phoneCtrl,
    required this.addressCtrl,
    required this.currentPassCtrl,
    required this.newPassCtrl,
    required this.showPass,
    required this.showNewPass,
    required this.isLoading,
    required this.onTogglePass,
    required this.onToggleNewPass,
    required this.onSave,
    required this.onCancel,
  });

  InputDecoration _deco(String hint, IconData icon) => InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppTheme.background,
        prefixIcon: Icon(icon, color: AppTheme.textLight, size: 20),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppTheme.divider, width: 1.5)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppTheme.divider, width: 1.5)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppTheme.primary, width: 2)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppTheme.error, width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppTheme.error, width: 2)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: GoogleFonts.lato(color: AppTheme.textLight, fontSize: 15),
        errorStyle: GoogleFonts.lato(color: AppTheme.error, fontSize: 12),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.divider),
        boxShadow: const [
          BoxShadow(
              color: AppTheme.cardShadow, blurRadius: 16, offset: Offset(0, 4))
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                    color: AppTheme.primaryVeryLight,
                    borderRadius: BorderRadius.circular(11)),
                child: const Icon(Icons.edit_rounded,
                    color: AppTheme.primary, size: 20)),
            const SizedBox(width: 14),
            Expanded(
                child: Text('Edit Profil',
                    style: GoogleFonts.playfairDisplay(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary))),
          ]),
          const SizedBox(height: 20),
          const Divider(color: AppTheme.divider),
          const SizedBox(height: 20),

          _FLabel('Nama Lengkap *'),
          const SizedBox(height: 8),
          TextFormField(
            controller: nameCtrl,
            textCapitalization: TextCapitalization.words,
            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
            decoration:
                _deco('Nama lengkap Anda', Icons.person_outline_rounded),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Nama tidak boleh kosong';
              if (v.trim().length < 3) return 'Nama minimal 3 karakter';
              return null;
            },
          ),
          const SizedBox(height: 14),

          _FLabel('Email *'),
          const SizedBox(height: 8),
          TextFormField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
            decoration: _deco('Email Anda', Icons.email_outlined),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Email tidak boleh kosong';
              if (!v.contains('@')) return 'Format email tidak valid';
              return null;
            },
          ),
          const SizedBox(height: 14),

          _FLabel('Nomor HP *'),
          const SizedBox(height: 8),
          TextFormField(
            controller: phoneCtrl,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9\-+\s()]'))
            ],
            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
            decoration: _deco('Nomor HP / WhatsApp', Icons.phone_outlined),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Nomor HP tidak boleh kosong';
              final d = v.replaceAll(RegExp(r'\D'), '');
              if (d.length < 9) return 'Nomor HP tidak valid';
              return null;
            },
          ),
          const SizedBox(height: 14),

          _FLabel('Alamat *'),
          const SizedBox(height: 8),
          TextFormField(
            controller: addressCtrl,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
            decoration:
                _deco('Alamat lengkap Anda', Icons.location_on_outlined),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Alamat tidak boleh kosong';
              return null;
            },
          ),
          const SizedBox(height: 20),

          // Change password section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.divider)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.lock_outline_rounded,
                    size: 16, color: AppTheme.textSecondary),
                const SizedBox(width: 8),
                Text('Ganti Password (Opsional)',
                    style: GoogleFonts.lato(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary)),
              ]),
              const SizedBox(height: 12),
              Text('Kosongkan jika tidak ingin mengganti password.',
                  style: GoogleFonts.lato(
                      fontSize: 12, color: AppTheme.textSecondary)),
              const SizedBox(height: 14),
              _FLabel('Password Saat Ini'),
              const SizedBox(height: 8),
              TextFormField(
                controller: currentPassCtrl,
                obscureText: !showPass,
                style:
                    GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
                decoration: _deco('Masukkan password saat ini',
                        Icons.lock_outline_rounded)
                    .copyWith(
                  suffixIcon: IconButton(
                      onPressed: onTogglePass,
                      icon: Icon(
                          showPass
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppTheme.textLight,
                          size: 20)),
                ),
              ),
              const SizedBox(height: 14),
              _FLabel('Password Baru'),
              const SizedBox(height: 8),
              TextFormField(
                controller: newPassCtrl,
                obscureText: !showNewPass,
                style:
                    GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
                decoration: _deco('Masukkan password baru', Icons.lock_rounded)
                    .copyWith(
                  suffixIcon: IconButton(
                      onPressed: onToggleNewPass,
                      icon: Icon(
                          showNewPass
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppTheme.textLight,
                          size: 20)),
                ),
                validator: (v) {
                  if (v != null && v.isNotEmpty && v.length < 6) {
                    return 'Password baru minimal 6 karakter';
                  }
                  return null;
                },
              ),
            ]),
          ),
          const SizedBox(height: 24),

          // Action buttons
          Row(children: [
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading ? null : onCancel,
                style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.textSecondary,
                    side: const BorderSide(color: AppTheme.divider, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: Text('Batal',
                    style: GoogleFonts.lato(
                        fontSize: 15, fontWeight: FontWeight.w600)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: ElevatedButton(
                onPressed: isLoading ? null : onSave,
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        AppTheme.primary.withValues(alpha: 0.6),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0),
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: Colors.white))
                    : Text('Simpan Perubahan',
                        style: GoogleFonts.lato(
                            fontSize: 15, fontWeight: FontWeight.w700)),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _FLabel extends StatelessWidget {
  final String text;
  const _FLabel(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: GoogleFonts.lato(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppTheme.textPrimary));
}
