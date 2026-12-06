import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/injection_container.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    try {
      final authService = sl<AuthService>();

      final bool isLoggedIn = authService.hasToken;

      debugPrint('========== SESSION CHECK ==========');
      debugPrint('Token exists: $isLoggedIn');
      debugPrint('Token: ${authService.token == null ? "NULL" : "SAVED"}');
      debugPrint('===================================');

      if (!mounted) return;

      if (isLoggedIn) {
        // Existing customer session.
        context.router.replaceAll([const CustomerDashboardRoute()]);
      } else {
        // No saved session: show public navigation.
        context.router.replaceAll([NavigationBarRoute()]);
      }
    } catch (e) {
      debugPrint('Session restoration error: $e');

      if (!mounted) return;

      context.router.replaceAll([NavigationBarRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              SizedBox(
                height: 32,
                width: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Loading...',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
