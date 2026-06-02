import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../utils/user_provider.dart';

class NavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback onLogout;

  const NavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onLogout,
  });

  static const _navItems = [
    _NavItem(label: 'Beranda', icon: Icons.home_rounded),
    _NavItem(label: 'Jadwal Dokter', icon: Icons.calendar_month_rounded),
    _NavItem(label: 'Reservasi', icon: Icons.book_online_rounded),
    _NavItem(label: 'Tentang Kami', icon: Icons.info_outline_rounded),
    _NavItem(label: 'Profil', icon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top; 
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;
    final user = UserProvider.of(context)?.currentUser;

    return Container(
      height: 70 + topPadding,
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(bottom: BorderSide(color: AppTheme.divider, width: 1)),
        boxShadow: [BoxShadow(color: AppTheme.cardShadow, blurRadius: 8, offset: Offset(0, 2))],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: topPadding, left: isWide ? 64 : 20, right: isWide? 64 : 20),
        child: Row(
          children: [
            // Logo
            GestureDetector(
              onTap: () => onTap(0),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(11)),
                      child: const Icon(Icons.medical_services_rounded,
                          color: Colors.white, size: 22)),
                    if (width > 480) ...[
                      const SizedBox(width: 12),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dental Sehat', style: GoogleFonts.playfairDisplay(
                              fontSize: 16, fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary)),
                          Text('Klinik Gigi Terpercaya', style: GoogleFonts.lato(
                              fontSize: 10, color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w500)),
                        ]),
                    ],
                  ],
                ),
              ),
            ),

            const Spacer(),

            if (isWide) ...[
              // Nav links (exclude Profil from main row)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(4, (i) => _NavLink(
                  label: _navItems[i].label,
                  isActive: currentIndex == i,
                  onTap: () => onTap(i),
                )),
              ),
              const SizedBox(width: 12),

              // Profil avatar button
              _ProfileButton(
                initials: user?.initials ?? 'U',
                isActive: currentIndex == 4,
                onTap: () => onTap(4),
              ),
              const SizedBox(width: 8),

              // Logout button
              _LogoutButton(onLogout: onLogout),
            ] else
              _HamburgerButton(
                currentIndex: currentIndex,
                onTap: onTap,
                items: _navItems,
                onLogout: onLogout,
                userInitials: user?.initials ?? 'U',
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  const _NavItem({required this.label, required this.icon});
}

// ── Desktop nav link ───────────────────────────────────────────────────────────
class _NavLink extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  const _NavLink({required this.label, required this.isActive, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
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
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppTheme.primary
                : _hovered ? AppTheme.primaryVeryLight : Colors.transparent,
            borderRadius: BorderRadius.circular(50)),
          child: Text(widget.label, style: GoogleFonts.lato(
            fontSize: 13,
            fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
            color: widget.isActive ? Colors.white
                : _hovered ? AppTheme.primary : AppTheme.textSecondary)),
        ),
      ),
    );
  }
}

// ── Profile avatar button ──────────────────────────────────────────────────────
class _ProfileButton extends StatefulWidget {
  final String initials;
  final bool isActive;
  final VoidCallback onTap;
  const _ProfileButton({required this.initials, required this.isActive, required this.onTap});

  @override
  State<_ProfileButton> createState() => _ProfileButtonState();
}

class _ProfileButtonState extends State<_ProfileButton> {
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: widget.isActive ? AppTheme.primary
                : _hovered ? AppTheme.primaryVeryLight : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
              color: widget.isActive ? AppTheme.primary
                  : _hovered ? AppTheme.primary.withValues(alpha: 0.4) : AppTheme.divider),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 26, height: 26,
                decoration: BoxDecoration(
                  color: widget.isActive
                      ? Colors.white.withValues(alpha: 0.3)
                      : AppTheme.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle),
                child: Center(child: Text(widget.initials, style: GoogleFonts.lato(
                  fontSize: 11, fontWeight: FontWeight.w700,
                  color: widget.isActive ? Colors.white : AppTheme.primary)))),
              const SizedBox(width: 7),
              Text('Profil', style: GoogleFonts.lato(
                fontSize: 13, fontWeight: FontWeight.w600,
                color: widget.isActive ? Colors.white
                    : _hovered ? AppTheme.primary : AppTheme.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Logout Button ──────────────────────────────────────────────────────────────
class _LogoutButton extends StatefulWidget {
  final VoidCallback onLogout;
  const _LogoutButton({required this.onLogout});

  @override
  State<_LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<_LogoutButton> {
  bool _hovered = false;

  void _confirm(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [
          Container(width: 40, height: 40,
            decoration: BoxDecoration(color: AppTheme.errorLight,
                borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.logout_rounded, color: AppTheme.error, size: 20)),
          const SizedBox(width: 14),
          Text('Keluar', style: GoogleFonts.playfairDisplay(
              fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        ]),
        content: Text('Apakah Anda yakin ingin keluar dari sistem?',
            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textSecondary, height: 1.6)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Batal', style: GoogleFonts.lato(
                fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textSecondary))),
          ElevatedButton(
            onPressed: () { Navigator.pop(ctx); widget.onLogout(); },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error, foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 0),
            child: Text('Ya, Keluar', style: GoogleFonts.lato(
                fontSize: 14, fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => _confirm(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered ? AppTheme.errorLight : AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(50),
            border: Border.all(
              color: _hovered ? AppTheme.error.withValues(alpha: 0.4) : AppTheme.divider)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.logout_rounded, size: 15,
                color: _hovered ? AppTheme.error : AppTheme.textSecondary),
            const SizedBox(width: 6),
            Text('Keluar', style: GoogleFonts.lato(
                fontSize: 13, fontWeight: FontWeight.w600,
                color: _hovered ? AppTheme.error : AppTheme.textSecondary)),
          ]),
        ),
      ),
    );
  }
}

// ── Mobile hamburger ───────────────────────────────────────────────────────────
class _HamburgerButton extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<_NavItem> items;
  final VoidCallback onLogout;
  final String userInitials;

  const _HamburgerButton({
    required this.currentIndex,
    required this.onTap,
    required this.items,
    required this.onLogout,
    required this.userInitials,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Avatar tap to go to profile
        GestureDetector(
          onTap: () => onTap(4),
          child: Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: currentIndex == 4 ? AppTheme.primary : AppTheme.primaryVeryLight,
              shape: BoxShape.circle,
              border: Border.all(
                color: currentIndex == 4 ? AppTheme.primary : AppTheme.primaryLight.withValues(alpha: 0.5),
                width: 2)),
            child: Center(child: Text(userInitials, style: GoogleFonts.lato(
                fontSize: 13, fontWeight: FontWeight.w700,
                color: currentIndex == 4 ? Colors.white : AppTheme.primary)))),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: AppTheme.surface,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
              builder: (_) => _MobileDrawer(
                currentIndex: currentIndex,
                items: items,
                onLogout: onLogout,
                userInitials: userInitials,
                onTap: (i) { Navigator.pop(context); onTap(i); },
              ),
            );
          },
          icon: const Icon(Icons.menu_rounded, color: AppTheme.textPrimary, size: 26)),
      ],
    );
  }
}

// ── Mobile drawer ──────────────────────────────────────────────────────────────
class _MobileDrawer extends StatelessWidget {
  final int currentIndex;
  final List<_NavItem> items;
  final Function(int) onTap;
  final VoidCallback onLogout;
  final String userInitials;

  const _MobileDrawer({
    required this.currentIndex,
    required this.items,
    required this.onTap,
    required this.onLogout,
    required this.userInitials,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: SingleChildScrollView( // <--- PERBAIKAN: SingleChildScrollView DITAMBAHKAN DI SINI
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(child: Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                    color: AppTheme.divider, borderRadius: BorderRadius.circular(2)))),

              // User avatar header
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryVeryLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primaryLight.withValues(alpha: 0.4))),
                child: Row(children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: AppTheme.primary, shape: BoxShape.circle),
                    child: Center(child: Text(userInitials, style: GoogleFonts.playfairDisplay(
                        fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)))),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Menu Navigasi', style: GoogleFonts.playfairDisplay(
                        fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                    Text('Pilih halaman yang ingin dibuka', style: GoogleFonts.lato(
                        fontSize: 12, color: AppTheme.textSecondary)),
                  ])),
                ]),
              ),

              const Divider(),
              const SizedBox(height: 4),

              ...List.generate(items.length, (i) {
                final isActive = currentIndex == i;
                final isProfile = i == 4;
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 3),
                  decoration: BoxDecoration(
                    color: isActive
                        ? (isProfile ? AppTheme.primaryVeryLight : AppTheme.primaryVeryLight)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    leading: isProfile
                        ? Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(
                              color: isActive ? AppTheme.primary : AppTheme.primaryVeryLight,
                              shape: BoxShape.circle),
                            child: Center(child: Text(userInitials, style: GoogleFonts.lato(
                                fontSize: 12, fontWeight: FontWeight.w700,
                                color: isActive ? Colors.white : AppTheme.primary))))
                        : Icon(items[i].icon,
                            color: isActive ? AppTheme.primary : AppTheme.textSecondary, size: 22),
                    title: Text(items[i].label, style: GoogleFonts.lato(
                        fontSize: 15,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                        color: isActive ? AppTheme.primary : AppTheme.textPrimary)),
                    trailing: isActive
                        ? const Icon(Icons.arrow_forward_ios_rounded,
                            size: 14, color: AppTheme.primary)
                        : null,
                    onTap: () => onTap(i),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                );
              }),

              const SizedBox(height: 4),
              const Divider(),
              const SizedBox(height: 4),

              // Logout
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.errorLight.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading: const Icon(Icons.logout_rounded, color: AppTheme.error, size: 22),
                  title: Text('Keluar', style: GoogleFonts.lato(
                      fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.error)),
                  onTap: () {
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: AppTheme.surface,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Text('Keluar', style: GoogleFonts.playfairDisplay(
                            fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                        content: Text('Apakah Anda yakin ingin keluar?',
                            style: GoogleFonts.lato(fontSize: 15, color: AppTheme.textSecondary)),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: Text('Batal', style: GoogleFonts.lato(
                                fontSize: 14, fontWeight: FontWeight.w600,
                                color: AppTheme.textSecondary))),
                          ElevatedButton(
                            onPressed: () { Navigator.pop(ctx); onLogout(); },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.error, foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              elevation: 0),
                            child: Text('Ya, Keluar', style: GoogleFonts.lato(
                                fontSize: 14, fontWeight: FontWeight.w700))),
                        ],
                      ),
                    );
                  },
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}