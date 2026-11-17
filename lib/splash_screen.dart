import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/router/app_router.dart';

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
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    context.router.replace(const CleanKathmanduRoute());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // KMC Logo
              // Container(
              //   height: 120,
              //   width: 120,
              //   padding: const EdgeInsets.all(12),
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     shape: BoxShape.circle,
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.green.withOpacity(0.12),
              //         blurRadius: 20,
              //         spreadRadius: 4,
              //       ),
              //     ],
              //   ),
              //   // child: Image.asset(
              //   //   'images/kmcLogo.png',
              //   //   fit: BoxFit.contain,
              //   // ),
              // ),

              const SizedBox(height: 24),

              // // App Name
              // const Text(
              //   'काठमाडौँ महानगरपालिका',
              //   textAlign: TextAlign.center,
              //   style: TextStyle(
              //     fontSize: 21,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xFF2E7D32),
              //   ),
              // ),

              // const SizedBox(height: 8),

              // const Text(
              //   'फोहोर व्यवस्थापन प्रणाली',
              //   style: TextStyle(
              //     fontSize: 15,
              //     color: Colors.black54,
              //   ),
              // ),

              // Loading Indicator
              const SizedBox(
                height: 32,
                width: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(0xFF2E7D32),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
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
