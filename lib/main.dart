import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'theme/app_theme.dart';
import 'models/user_model.dart';
import 'utils/navigator_provider.dart';
import 'utils/user_provider.dart';
import 'widgets/nav_bar.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/reservation_screen.dart';
import 'screens/about_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DentalClinicApp());
}

class DentalClinicApp extends StatelessWidget {
  const DentalClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik Dental Sehat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      locale: const Locale('id', 'ID'),
      home: const AppEntry(),
    );
  }
}

// ── Halaman yang ditampilkan di auth flow ──────────────────────────────────────
enum _AuthView { login, register }

// ── App Entry — mengelola login, register, user state ─────────────────────────
class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  bool _isLoggedIn = false;
  _AuthView _authView = _AuthView.login;
  UserModel? _currentUser;
  final List<UserModel> _registeredUsers = [];

  // Akun admin bawaan
  static const _adminEmail = 'admin@dentalsehat.id';
  static const _adminPassword = 'dental123';

  void _handleLoginSuccess(UserModel user) {
    setState(() {
      _currentUser = user;
      _isLoggedIn = true;
    });
  }

  

  void _handleRegister(UserModel user) {
    setState(() {
      _registeredUsers.add(user);
    });
  }

  void _handleUpdateProfile(UserModel updatedUser) {
    setState(() {
      _currentUser = updatedUser;
      // Update in registered users list too
      final idx = _registeredUsers.indexWhere((u) => u.email == updatedUser.email);
      if (idx >= 0) {
        _registeredUsers[idx] = updatedUser;
      }
    });
  }

  void _handleLogout() {
    setState(() {
      _isLoggedIn = false;
      _currentUser = null;
      _authView = _AuthView.login;
    });
  }

  bool _validateLogin(String email, String password) {
    // Check admin
    if (email == _adminEmail && password == _adminPassword) return true;
    // Check registered users
    return _registeredUsers.any(
      (u) => u.email.toLowerCase() == email.toLowerCase() && u.password == password,
    );
  }

  UserModel? _getUserByEmail(String email) {
    if (email.toLowerCase() == _adminEmail.toLowerCase()) {
      return UserModel(
        name: 'Admin Dental Sehat',
        email: _adminEmail,
        phone: '+62 21-8888-9999',
        address: 'Jl. Kesehatan No. 88, Jakarta Selatan',
        password: _adminPassword,
        registeredAt: DateTime(2012, 1, 1),
      );
    }
    try {
      return _registeredUsers.firstWhere(
        (u) => u.email.toLowerCase() == email.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return UserProvider(
      currentUser: _currentUser,
      registeredUsers: _registeredUsers,
      onLogin: _handleLoginSuccess,
      onRegister: _handleRegister,
      onUpdateProfile: _handleUpdateProfile,
      onLogout: _handleLogout,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: _isLoggedIn
            ? MainShell(key: const ValueKey('shell'), onLogout: _handleLogout)
            : _authView == _AuthView.login
                ? LoginScreen(
                    key: const ValueKey('login'),
                    onLoginSuccess: (email, pass) {
                      if (_validateLogin(email, pass)) {
                        final user = _getUserByEmail(email);
                        if (user != null) _handleLoginSuccess(user);
                        return true;
                      }
                      return false;
                    },
                    onGoToRegister: () => setState(() => _authView = _AuthView.register),
                  )
                : RegisterScreen(
                    key: const ValueKey('register'),
                    onBackToLogin: () => setState(() => _authView = _AuthView.login),
                    onRegisterSuccess: (user) {
                      _handleRegister(user);
                      _handleLoginSuccess(user);
                    },
                  ),
      ),
    );
  }
}

// ── Main Shell ─────────────────────────────────────────────────────────────────
class MainShell extends StatefulWidget {
  final VoidCallback onLogout;
  const MainShell({super.key, required this.onLogout});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final _scrollController = ScrollController();

  static const _pages = [
    HomeScreen(),
    ScheduleScreen(),
    ReservationScreen(),
    AboutScreen(),
    ProfileScreen(),
  ];

  void _navigateTo(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppNavigator(
      navigateTo: _navigateTo,
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: Column(
          children: [
            NavBar(
              currentIndex: _currentIndex,
              onTap: _navigateTo,
              onLogout: widget.onLogout,
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: KeyedSubtree(
                  key: ValueKey<int>(_currentIndex),
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: _pages[_currentIndex],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}