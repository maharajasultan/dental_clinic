import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends InheritedWidget {
  final UserModel? currentUser;
  final List<UserModel> registeredUsers;
  final void Function(UserModel user) onLogin;
  final void Function(UserModel user) onRegister;
  final void Function(UserModel updatedUser) onUpdateProfile;
  final VoidCallback onLogout;

  const UserProvider({super.key, required this.currentUser,
    required this.registeredUsers, required this.onLogin,
    required this.onRegister, required this.onUpdateProfile,
    required this.onLogout, required super.child});

  static UserProvider? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UserProvider>();

  @override
  bool updateShouldNotify(UserProvider oldWidget) =>
      currentUser != oldWidget.currentUser ||
      registeredUsers.length != oldWidget.registeredUsers.length;
}