import 'package:flutter/material.dart';
import 'package:teamsync/core/storage/local_storage.dart';
import 'package:teamsync/view/auth/login_screen.dart';

class SessionManager {
  SessionManager._();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static bool _isLoggingOut = false;

  static Future<void> logout({
    String message = "Your session has expired. Please login again.",
  }) async {
    if (_isLoggingOut) return;

    _isLoggingOut = true;

    await LocalStorage.clear();

    final context = navigatorKey.currentContext;

    if (context != null) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),

        (route) => false,
      );

      Future.delayed(const Duration(milliseconds: 300), () {
        final currentContext = navigatorKey.currentContext;

        if (currentContext == null) return;

        ScaffoldMessenger.of(currentContext)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(message),

              behavior: SnackBarBehavior.floating,

              backgroundColor: Colors.red,
            ),
          );
      });
    }

    _isLoggingOut = false;
  }
}
