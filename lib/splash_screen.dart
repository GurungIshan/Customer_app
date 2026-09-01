import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/taskmanager_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    context.read<StandardDateBloc>().add(LoadLocalStandardDatesEvent());
    _navigateToNextScreen();
  }

  void _setupAnimation() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  // Future<void> _navigateToNextScreen() async {
  //   await Future.delayed(const Duration(seconds: 3));

  //   final hasToken = await _hasToken();

  //   if (!mounted) return;

  //   if (hasToken) {
  //     context.router.replace(const DashboardRoute());
  //   } else {
  //     context.router.replace(const HomeRoute());
  //   }
  // }

 Future<void> _navigateToNextScreen() async {
  await Future.delayed(const Duration(seconds: 3));

  if (!mounted) return;

  context.router.replace(
    TaskmanagerRoute(
      currentTeamInfo: null,
    ),
  );
}

  Future<bool> _hasToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return token != null && token.isNotEmpty;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromRGBO(6, 99, 122, 0.612),
              Color.fromRGBO(1, 56, 70, 0.612),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Logo
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 208, 230, 246),
                          Color.fromRGBO(14, 101, 123, 0.612),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(
                            255,
                            0,
                            0,
                            0,
                          ).withOpacity(0.2),
                          blurRadius: 10,
                          spreadRadius: 6,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(20), // space around logo
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        'assets/logos/meroDinLogo.png',
                        height: MediaQuery.of(context).size.height * 0.16,
                        width: MediaQuery.of(context).size.width * 0.35,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                        colorBlendMode: BlendMode.srcOver,
                        color: Colors.white.withOpacity(
                          0.02,
                        ), // subtle overlay for shine
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // App Title
                  Text(
                    'मेरो दिन',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 34,
                      letterSpacing: 2,
                      // Add gradient color effect
                      foreground: Paint()
                        ..shader = const LinearGradient(
                          colors: [
                            Color.fromARGB(255, 203, 239, 208), // soft blue
                            Color.fromARGB(255, 255, 255, 255), // teal blend
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
                      shadows: const [
                        Shadow(
                          offset: Offset(2, 3),
                          blurRadius: 6,
                          color: Colors.black45,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Tagline
                  Text(
                    "Your day, your way 🌞",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                          fontSize: 16,
                        ),
                  ),
                  const SizedBox(height: 40),

                  // Progress Indicator
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 3,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
