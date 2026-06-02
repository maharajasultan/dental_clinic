import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  final bool Function(String email, String password) onLoginSuccess;
  final VoidCallback onGoToRegister;

  const LoginScreen({
    super.key,
    required this.onLoginSuccess,
    required this.onGoToRegister,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _showPass = false;
  bool _isLoading = false;
  bool _rememberMe = false;
  String? _errorMessage;

  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnim =
        CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    setState(() => _errorMessage = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;

    final success = widget.onLoginSuccess(
      _emailCtrl.text.trim(),
      _passCtrl.text,
    );

    if (!success) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Email atau password salah. Silakan coba lagi.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 768;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: isWide ? _buildWideLayout() : _buildNarrowLayout(),
    );
  }

  Widget _buildWideLayout() {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.primaryDark, AppTheme.primary, Color(0xFF00897B)],
                stops: [0.0, 0.55, 1.0],
              ),
            ),
            child: Stack(
              children: [
                Positioned(top: -80, left: -80,
                  child: Container(width: 300, height: 300,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.05)))),
                Positioned(bottom: -60, right: -60,
                  child: Container(width: 260, height: 260,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.05)))),
                Padding(
                  padding: const EdgeInsets.all(56),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Container(width: 48, height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(14)),
                          child: const Icon(Icons.medical_services_rounded,
                              color: Colors.white, size: 26)),
                        const SizedBox(width: 14),
                        Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dental Sehat', style: GoogleFonts.playfairDisplay(
                                fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                            Text('Klinik Gigi Terpercaya', style: GoogleFonts.lato(
                                fontSize: 12, color: Colors.white70)),
                          ]),
                      ]),
                      const Spacer(),
                      Text('Selamat Datang\nKembali!', style: GoogleFonts.playfairDisplay(
                          fontSize: 46, fontWeight: FontWeight.w700,
                          color: Colors.white, height: 1.15, letterSpacing: -1.0)),
                      const SizedBox(height: 20),
                      Text(
                        'Masuk ke sistem Klinik Dental Sehat untuk mengakses '
                        'jadwal dokter, reservasi, dan layanan lainnya.',
                        style: GoogleFonts.lato(
                            fontSize: 16, color: Colors.white70, height: 1.7)),
                      const SizedBox(height: 40),
                      _FeatChip(icon: Icons.calendar_month_rounded, text: 'Jadwal Dokter'),
                      const SizedBox(height: 12),
                      _FeatChip(icon: Icons.book_online_rounded, text: 'Reservasi Online'),
                      const SizedBox(height: 12),
                      _FeatChip(icon: Icons.person_rounded, text: 'Profil & Data Diri'),
                      const Spacer(),
                      Text('© ${DateTime.now().year} Klinik Dental Sehat',
                          style: GoogleFonts.lato(fontSize: 13, color: Colors.white38)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: Container(
            color: AppTheme.surface,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 40),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                        position: _slideAnim, child: _buildForm()),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNarrowLayout() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(28, 60, 28, 40),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppTheme.primaryDark, AppTheme.primary])),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.medical_services_rounded,
                      color: Colors.white, size: 22)),
                const SizedBox(width: 12),
                Expanded(child: Text('Dental Sehat', style: GoogleFonts.playfairDisplay(
                    fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white))),
              ]),
              const SizedBox(height: 32),
              Text('Selamat Datang!', style: GoogleFonts.playfairDisplay(
                  fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white, height: 1.2)),
              const SizedBox(height: 8),
              Text('Masuk untuk melanjutkan ke sistem klinik.', style: GoogleFonts.lato(
                  fontSize: 14, color: Colors.white70, height: 1.6)),
            ]),
          ),
          Container(
            color: AppTheme.surface,
            padding: const EdgeInsets.all(28),
            child: FadeTransition(opacity: _fadeAnim, child: _buildForm()),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Masuk ke Akun', style: GoogleFonts.playfairDisplay(
            fontSize: 28, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 6),
        Text('Silakan masukkan email dan password Anda.', style: GoogleFonts.lato(
            fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
        const SizedBox(height: 24),

        // Error
        if (_errorMessage != null) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.errorLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.error.withValues(alpha: 0.3))),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.error_outline_rounded, size: 16, color: AppTheme.error),
              const SizedBox(width: 10),
              Expanded(child: Text(_errorMessage!, style: GoogleFonts.lato(
                  fontSize: 13, color: AppTheme.error, height: 1.5))),
            ]),
          ),
          const SizedBox(height: 20),
        ],

        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Email
              _Label('Email'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
                decoration: _deco('Masukkan email Anda', Icons.email_outlined),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Email tidak boleh kosong';
                  if (!v.contains('@')) return 'Format email tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 18),

              // Password
              _Label('Password'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passCtrl,
                obscureText: !_showPass,
                style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textPrimary),
                decoration: _deco('Masukkan password Anda', Icons.lock_outline_rounded)
                    .copyWith(
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _showPass = !_showPass),
                    icon: Icon(_showPass
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                        color: AppTheme.textLight, size: 20)),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Password tidak boleh kosong';
                  if (v.length < 6) return 'Password minimal 6 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              // Remember me
              Row(children: [
                SizedBox(width: 20, height: 20,
                  child: Checkbox(
                    value: _rememberMe,
                    onChanged: (v) => setState(() => _rememberMe = v ?? false),
                    activeColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    side: const BorderSide(color: AppTheme.divider, width: 1.5))),
                const SizedBox(width: 10),
                Text('Ingat saya', style: GoogleFonts.lato(
                    fontSize: 14, color: AppTheme.textSecondary)),
                const Spacer(),
                MouseRegion(cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Hubungi admin: admin@dentalsehat.id',
                            style: GoogleFonts.lato(fontSize: 14, color: Colors.white)),
                        backgroundColor: AppTheme.primary,
                        behavior: SnackBarBehavior.floating,
                        margin: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                    child: Text('Lupa password?', style: GoogleFonts.lato(
                        fontSize: 14, color: AppTheme.primary, fontWeight: FontWeight.w600)))),
              ]),
              const SizedBox(height: 26),

              // Login button
              SizedBox(width: double.infinity, height: 54,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary, foregroundColor: Colors.white,
                    disabledBackgroundColor: AppTheme.primary.withValues(alpha: 0.6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0),
                  child: _isLoading
                      ? const SizedBox(width: 22, height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                      : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Icon(Icons.login_rounded, size: 20),
                          const SizedBox(width: 10),
                          Text('Masuk', style: GoogleFonts.lato(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                        ]),
                ),
              ),
              const SizedBox(height: 24),

              // Go to register
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Belum punya akun? ', style: GoogleFonts.lato(
                    fontSize: 14, color: AppTheme.textSecondary)),
                MouseRegion(cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: widget.onGoToRegister,
                    child: Text('Daftar di sini', style: GoogleFonts.lato(
                        fontSize: 14, color: AppTheme.primary,
                        fontWeight: FontWeight.w700)))),
              ]),
            ],
          ),
        ),

        const SizedBox(height: 28),
        Center(child: Text('© ${DateTime.now().year} Klinik Dental Sehat.',
            style: GoogleFonts.lato(fontSize: 12, color: AppTheme.textLight),
            textAlign: TextAlign.center)),
      ],
    );
  }

  InputDecoration _deco(String hint, IconData icon) => InputDecoration(
    hintText: hint, filled: true, fillColor: AppTheme.background,
    prefixIcon: Icon(icon, color: AppTheme.textLight, size: 20),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.divider, width: 1.5)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.divider, width: 1.5)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.primary, width: 2)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.error, width: 1.5)),
    focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.error, width: 2)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    hintStyle: GoogleFonts.lato(color: AppTheme.textLight, fontSize: 15),
    errorStyle: GoogleFonts.lato(color: AppTheme.error, fontSize: 12),
  );
}

class _FeatChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _FeatChip({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 36, height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: Colors.white, size: 18)),
      const SizedBox(width: 14),
      Text(text, style: GoogleFonts.lato(
          fontSize: 15, color: Colors.white, fontWeight: FontWeight.w500)),
    ]);
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: GoogleFonts.lato(fontSize: 13, fontWeight: FontWeight.w700,
          color: AppTheme.textPrimary));
}