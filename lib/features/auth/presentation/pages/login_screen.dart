import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/auth/domain/models/auth_payload.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_state.dart';

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(backgroundColor: Colors.red, content: Text(state.message)),
          );
        }
        if (state is LoginSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Login Successful!'),
              backgroundColor: Colors.green,
            ),
          );

          // context.router.replace(DashboardRoute());
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [gradientColors.topColor, gradientColors.bottomColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Circular colored logo
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    gradientColors.topColor,
                                    gradientColors.bottomColor,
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
                              padding: const EdgeInsets.all(
                                20,
                              ), // space around logo
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Image.asset(
                                  'assets/logos/meroDinLogo.png',
                                  height:
                                      MediaQuery.of(context).size.height * 0.16,
                                  width:
                                      MediaQuery.of(context).size.width * 0.35,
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
                            Text(
                              'मेरो दिन',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 34,
                                // letterSpacing: 2,
                                // Add gradient color effect
                                foreground: Paint()
                                  ..shader = const LinearGradient(
                                    colors: [
                                      Color.fromARGB(
                                        255,
                                        203,
                                        239,
                                        208,
                                      ), // soft blue
                                      Color.fromARGB(
                                        255,
                                        255,
                                        255,
                                        255,
                                      ), // teal blend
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
                          ],
                        ),
                        Column(
                          children: [
                            const SizedBox(height: 16),
                            const Text(
                              'Make Today Count',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'One app to plan, track, and celebrate your day.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 34),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: const Text(
                              'लगइन गर्नुहोस',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Email Field
                        TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'इमेल',
                            labelStyle: const TextStyle(color: Colors.white),

                            floatingLabelStyle: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Roboto',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 2),
                                  blurRadius: 5,
                                  color: Color.fromARGB(66, 0, 0, 0),
                                ),
                              ],
                            ),

                            filled: true,
                            fillColor: Colors.white.withOpacity(0.4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: const Icon(
                              Icons.email_outlined,
                              color: Color.fromARGB(255, 94, 92, 92),
                            ),
                            errorStyle: const TextStyle(
                              color: Color.fromARGB(222, 255, 31, 31),
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 1,
                                  color: Color.fromARGB(66, 109, 65, 65),
                                ),
                              ],
                            ),
                          ),
                          validator: (value) =>
                              value!.isEmpty ? 'तपाईंको इमेल लेख्नुहोस्' : null,
                        ),

                        const SizedBox(height: 16),

                        // Password Field
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          decoration: InputDecoration(
                            labelText: 'पासवर्ड',
                            labelStyle: TextStyle(color: Colors.white),

                            floatingLabelStyle: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Roboto',
                              fontSize: 20,
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: Color.fromARGB(255, 94, 92, 92),
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: const Color.fromARGB(255, 94, 92, 92),
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            errorStyle: const TextStyle(
                              color: Color.fromARGB(222, 255, 31, 31),
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              shadows: [
                                Shadow(
                                  offset: Offset(0, 1),
                                  blurRadius: 1,
                                  color: Color.fromARGB(66, 109, 65, 65),
                                ),
                              ],
                            ),
                          ),
                          validator: (value) => value!.isEmpty
                              ? 'तपाईंको पासवर्ड लेख्नुहोस्।'
                              : null,
                        ),
                        const SizedBox(height: 24),

                        // Login Button
                        state is AuthLoading
                            ? const Center(child: CircularProgressIndicator())
                            : ElevatedButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    final username = _emailController.text
                                        .trim();
                                    final password = _passwordController.text
                                        .trim();
                                    AuthPayload payload = AuthPayload(
                                      username: username,
                                      password: password,
                                    );
                                    context.read<AuthBloc>().add(
                                      LoginSubmitted(payload),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    233,
                                    233,
                                    233,
                                  ),
                                  minimumSize: const Size(double.infinity, 48),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'लगइन',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.none,
                                    color: Color.fromARGB(255, 2, 85, 7),
                                  ),
                                ),
                              ),
                        const SizedBox(height: 14),
                        Center(
                          child: TextButton(
                            onPressed: () {
                              context.router.push(SignUpRoute());
                            },
                            child: const Text(
                              "खाता छैन? एउटा बनाउनुहोस्",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),

                        Center(
                          child: TextButton.icon(
                            onPressed: () {
                              context.router.push(HomeRoute());
                            },
                            icon: const Icon(
                              Icons.home,
                              color: Color.fromARGB(255, 230, 230, 230),
                            ),
                            label: const Text(
                              "Go back to Home",
                              style: TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 230, 230, 230),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
