import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/auth/domain/models/sign_up_payload.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_state.dart';

@RoutePage()
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  bool _obscurePassword = true;
  @override
  void dispose() {
    super.dispose();
    _userNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = Theme.of(context).extension<AppGradientColors>()!;
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is SignUpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(backgroundColor: Colors.red, content: Text(state.message)),
          );
          // Fluttertoast.showToast(msg: state.message, gravity: ToastGravity.TOP);
        }
        if (state is SignUpSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.green,
              content: Text('SignUp Successful!'),
            ),
          );
          // Fluttertoast.showToast(
          //   msg: "SignUp Sucessfull! Please Login again to continue",
          //   gravity: ToastGravity.TOP,
          //   backgroundColor: Colors.green,
          // );
          context.router.replace(LoginRoute());
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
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
                        const SizedBox(height: 4),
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
                        const SizedBox(height: 24),

                        // Title
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Text(
                            'मेरो दिन',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 40,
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
                        ),
                        const SizedBox(height: 8),

                        // const Text(
                        //   'सुरु गरौं।',
                        //   style: TextStyle(
                        //     fontSize: 22,
                        //     fontWeight: FontWeight.w800,
                        //     color: Color.fromARGB(255, 255, 255, 255),
                        //     letterSpacing: 1.2,
                        //     shadows: [
                        //       Shadow(
                        //         offset: Offset(2, 2),
                        //         blurRadius: 6,
                        //         color: Colors.black38,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        const SizedBox(height: 24),

                        //Sign Up Form Section
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: const Text(
                              'खाता बनाउनुहोस्',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // First Name
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: const Color.fromARGB(31, 96, 95, 95),
                            //     blurRadius: 22,
                            //     offset: Offset(1, 1),
                            //   ),
                            // ],
                          ),
                          child: TextFormField(
                            controller: _firstNameController,
                            decoration: InputDecoration(
                              labelText: 'पहिलो नाम (First Name)',
                              labelStyle: TextStyle(color: Colors.white),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.4),
                              floatingLabelStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 20,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color.fromARGB(255, 94, 92, 92),
                              ),
                              // focusedBorder: OutlineInputBorder(
                              //   borderRadius: BorderRadius.circular(12),
                              //   borderSide: BorderSide(
                              //     color: Color.fromARGB(255, 93, 59, 214),
                              //     width: 1,
                              //   ),
                              // ),
                              errorStyle: const TextStyle(
                                color: Color.fromARGB(255, 243, 0, 0),
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                            ),
                            validator: (value) => value!.isEmpty
                                ? 'तपाईंको पहिलो नाम लेख्नुहोस्'
                                : null,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Last Name
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 8,
                            //     offset: Offset(0, 4),
                            //   ),
                            // ],
                          ),
                          child: TextFormField(
                            controller: _lastNameController,
                            decoration: InputDecoration(
                              labelText: 'थर (Last Name)',
                              labelStyle: TextStyle(color: Colors.white),

                              filled: true,
                              fillColor: Colors.white.withOpacity(0.4),
                              floatingLabelStyle: const TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 20,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color.fromARGB(255, 94, 92, 92),
                              ),
                              // focusedBorder: OutlineInputBorder(
                              //   borderRadius: BorderRadius.circular(12),
                              //   borderSide: BorderSide(
                              //     color: Color.fromARGB(255, 158, 224, 156),
                              //     width: 2,
                              //   ),
                              // ),
                              errorStyle: const TextStyle(
                                color: Color.fromARGB(255, 243, 0, 0),
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                            ),
                            validator: (value) =>
                                value!.isEmpty ? 'तपाईंको थर लेख्नुहोस्' : null,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // User Name
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 8,
                            //     offset: Offset(0, 4),
                            //   ),
                            // ],
                          ),
                          child: TextFormField(
                            controller: _userNameController,
                            decoration: InputDecoration(
                              labelText: 'युजरनेम (Username)',
                              labelStyle: TextStyle(color: Colors.white),

                              filled: true,
                              fillColor: Colors.white.withOpacity(0.4),
                              floatingLabelStyle: const TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 20,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.person_outline,
                                color: Color.fromARGB(255, 94, 92, 92),
                              ),
                              // focusedBorder: OutlineInputBorder(
                              //   borderRadius: BorderRadius.circular(12),
                              //   borderSide: BorderSide(
                              //     color: Color.fromARGB(255, 158, 224, 156),
                              //     width: 2,
                              //   ),
                              // ),
                              errorStyle: const TextStyle(
                                color: Color.fromARGB(255, 243, 0, 0),
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                            ),
                            validator: (value) => value!.isEmpty
                                ? 'तपाईंको पूरा नाम लेख्नुहोस्'
                                : null,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Email
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 8,
                            //     offset: Offset(0, 4),
                            //   ),
                            // ],
                          ),
                          child: TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'इमेल (Email)',
                              labelStyle: TextStyle(color: Colors.white),

                              filled: true,
                              fillColor: Colors.white.withOpacity(0.4),
                              floatingLabelStyle: const TextStyle(
                                color: Color.fromARGB(255, 252, 252, 252),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 20,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.email_outlined,
                                color: Color.fromARGB(255, 94, 92, 92),
                              ),
                              // focusedBorder: OutlineInputBorder(
                              //   borderRadius: BorderRadius.circular(12),
                              //   borderSide: BorderSide(
                              //     color: Color.fromARGB(255, 158, 224, 156),
                              //     width: 2,
                              //   ),
                              // ),
                              errorStyle: const TextStyle(
                                color: Color.fromARGB(255, 243, 0, 0),
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                            ),
                            validator: (value) => value!.isEmpty
                                ? 'तपाईंको इमेल लेख्नुहोस्'
                                : null,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Password
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     blurRadius: 8,
                            //     offset: Offset(0, 4),
                            //   ),
                            // ],
                          ),
                          child: TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              labelText: 'पासवर्ड (Password)',
                              labelStyle: TextStyle(color: Colors.white),

                              filled: true,
                              fillColor: Colors.white.withOpacity(0.4),
                              floatingLabelStyle: const TextStyle(
                                color: Color.fromARGB(255, 255, 255, 255),
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Roboto',
                                fontSize: 20,
                              ),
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
                              // focusedBorder: OutlineInputBorder(
                              //   borderRadius: BorderRadius.circular(12),
                              //   borderSide: BorderSide(
                              //     color: Color.fromARGB(255, 158, 224, 156),
                              //     width: 2,
                              //   ),
                              // ),
                              errorStyle: const TextStyle(
                                color: Color.fromARGB(255, 243, 0, 0),
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                            ),
                            validator: (value) => value!.length < 6
                                ? 'पासवर्ड कम्तीमा ६ वटा अक्षर हुनु पर्छ।'
                                : null,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Sign Up Button
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final userName = _userNameController.text.trim();
                              final email = _emailController.text.trim();
                              final password = _passwordController.text.trim();
                              final firstName = _firstNameController.text
                                  .trim();
                              final lastName = _lastNameController.text.trim();
                              SignUpPayload payload = SignUpPayload(
                                username: userName,
                                password: password,
                                firstName: firstName,
                                lastName: lastName,
                                email: email,
                                userGroupId: '1',
                              );
                              context.read<AuthBloc>().add(
                                SignUpSubmitted(payload),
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
                            'खाता बनाउनुहोस्',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 2, 85, 7),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Go to Login
                        Center(
                          child: TextButton(
                            onPressed: () {
                              context.router.push(LoginRoute());
                            },
                            child: const Text(
                              "पहिले नै खाता छ? लगइन गर्नुहोस्",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                decoration: TextDecoration.underline,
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
