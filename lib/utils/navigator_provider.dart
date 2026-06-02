import 'package:flutter/material.dart';

class AppNavigator extends InheritedWidget {
  final void Function(int index) navigateTo;

  const AppNavigator({
    super.key,
    required this.navigateTo,
    required super.child,
  });

  static AppNavigator? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppNavigator>();
  }

  @override
  bool updateShouldNotify(AppNavigator oldWidget) =>
      navigateTo != oldWidget.navigateTo;
}