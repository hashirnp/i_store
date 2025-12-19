import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  NavigatorState? get _navigator => navigatorKey.currentState;

  /// Push new page
  Future<T?> push<T>(Widget page) {
    return _navigator!.push<T>(MaterialPageRoute(builder: (_) => page));
  }

  /// Replace current page
  Future<T?> pushReplacement<T>(Widget page) {
    return _navigator!.pushReplacement<T, T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Clear stack and push (Splash → Home, Logout)
  Future<T?> pushAndRemoveUntil<T>(Widget page) {
    return _navigator!.pushAndRemoveUntil<T>(
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  /// Pop current page
  void pop<T>([T? result]) {
    _navigator!.pop(result);
  }

  /// Pop until first route
  void popToRoot() {
    _navigator!.popUntil((route) => route.isFirst);
  }

  /// Check if can pop
  bool canPop() {
    return _navigator!.canPop();
  }

  /// Show dialog
  Future<T?> showAppDialog<T>(Widget dialog) {
    return showDialog<T>(context: _navigator!.context, builder: (_) => dialog);
  }

  /// Show bottom sheet
  Future<T?> showBottomSheet<T>(Widget sheet) {
    return showModalBottomSheet<T>(
      context: _navigator!.context,
      builder: (_) => sheet,
    );
  }
}
