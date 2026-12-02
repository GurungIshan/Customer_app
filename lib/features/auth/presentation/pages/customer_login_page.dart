import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/constants/strings.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/bloc/customer_auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/event/customer_auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/state/customer_auth_state.dart';
import 'package:mero_din_app/features/auth/presentation/pages/otp_page.dart';
import 'package:mero_din_app/features/customer/presentation/pages/customer_dashboard_page.dart';
import 'package:mero_din_app/features/feedback/presentation/widget/show_custom_snack.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/navigation_bar.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../../domain/entities/customer_login_entity.dart';

/// Change these colours to re-theme the whole page.
const Color _kPrimary = Color(0xFF1565C0);
const Color _kText = Color(0xFF1B2433);

@RoutePage()
class SignInPage2 extends StatefulWidget {
  const SignInPage2({
    super.key,
    this.clientCode,
    this.imageUrl,
    this.phoneNumber,
    this.name,
  });

  final String? clientCode;
  final String? imageUrl;
  final String? phoneNumber;
  final String? name;
  @override
  State<SignInPage2> createState() => _SignInPage2State();
}

class _SignInPage2State extends State<SignInPage2> {
  final GlobalKey<FormState> globalFormKey = GlobalKey<FormState>();

  final TextEditingController cardController = TextEditingController();
  final TextEditingController clientCodeController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController wardController = TextEditingController();

  late final Future<String> appVersionFuture;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    clientCodeController.text = widget.clientCode ?? '';
    phoneController.text = widget.phoneNumber ?? '';

    appVersionFuture = getAppCodeName();
  }

  @override
  void dispose() {
    cardController.dispose();
    clientCodeController.dispose();
    phoneController.dispose();
    wardController.dispose();

    SystemChrome.restoreSystemUIOverlays();

    super.dispose();
  }

  Future<String> getAppCodeName() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();

      debugPrint('App Name: ${packageInfo.appName}');
      debugPrint('Package Name: ${packageInfo.packageName}');
      debugPrint('App Version: ${packageInfo.version}');
      debugPrint('Build Number: ${packageInfo.buildNumber}');

      return packageInfo.version;
    } catch (e, stackTrace) {
      debugPrint('Unable to get app information: $e');
      debugPrintStack(stackTrace: stackTrace);
      return '-----';
    }
  }

  Future<String> _getDeviceId() async {
    String deviceId = '';

    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        deviceId = androidInfo.id;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        deviceId = iosInfo.identifierForVendor ?? '';
      }
    } on PlatformException catch (e) {
      debugPrint('Failed to get device ID: ${e.message}');
    }

    return deviceId;
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    final String cardNo = cardController.text.trim();
    final String mobileNo = phoneController.text.trim();

    String clientID = clientCodeController.text.trim();

    if (AppString.clientCode.isNotEmpty) {
      clientID = AppString.clientCode;
    }

    if (clientID.isEmpty) {
      showCustomSnackBar(
        context,
        'ग्राहक कोड खाली हुन सक्दैन',
        title: 'ग्राहक कोड',
      );
      return;
    }

    if (cardNo.isEmpty) {
      showCustomSnackBar(
        context,
        'कार्ड नम्बर खाली हुन सक्दैन',
        title: 'कार्ड नम्बर',
      );
      return;
    }

    if (mobileNo.isEmpty) {
      showCustomSnackBar(
        context,
        'मोबाइल नम्बर खाली हुन सक्दैन',
        title: 'मोबाइल नम्बर',
      );
      return;
    }

    try {
      final String fcmToken = '';
      // await FirebaseMessaging.instance.getToken() ?? '';

      final String deviceId = await _getDeviceId();

      debugPrint('FCM Token: $fcmToken');

      if (!mounted) return;

      final loginEntity = CustomerLoginEntity(
        cardNo: cardNo,
        mobileNo: mobileNo,
        clientID: clientID,
        grantType: 'password',
        deviceID: deviceId,
        fcmToken: fcmToken,
      );

      context.read<CustomerAuthBloc>().add(
        CustomerLoginSubmitted(loginEntity: loginEntity),
      );
    } catch (e) {
      if (!mounted) return;

      showCustomSnackBar(
        context,
        'Unable to prepare login. Please try again.',
        title: 'Error',
      );

      debugPrint('Customer login preparation error: $e');
    }
  }

  void _loadCustomerDataAndNavigate() {
    if (!mounted) return;

    context.router.replaceAll([const CustomerDashboardRoute()]);
  }

  void _updateClusterFromWard(String value) {
    final int? wardNumber = int.tryParse(value);

    if (wardNumber == null) {
      clientCodeController.clear();
      return;
    }

    String? matchedCluster;

    ApiConstants.clusterWardMap.forEach((cluster, wards) {
      if (wards.contains(wardNumber)) {
        matchedCluster = cluster;
      }
    });

    if (matchedCluster != null) {
      clientCodeController.text = matchedCluster!;
    } else {
      clientCodeController.clear();

      showCustomSnackBar(
        context,
        'No cluster found for this ward',
        title: 'Invalid Ward',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // UI helpers
  // ---------------------------------------------------------------------------

  static const double _fieldRadius = 16;
  static const double _fieldHeight = 60;

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
  }) {
    OutlineInputBorder border(Color color, [double width = 1.2]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(_fieldRadius),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 16, color: Colors.black54),
      prefixIcon: Icon(icon, size: 24, color: _kPrimary),
      filled: true,
      fillColor: const Color(0xFFF5F8FC),
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      border: border(Colors.grey.shade300),
      enabledBorder: border(Colors.grey.shade300),
      focusedBorder: border(_kPrimary, 2),
    );
  }

  Widget _buildLogo() {
    final bool hasImage =
        widget.imageUrl != null && widget.imageUrl!.isNotEmpty;

    return Container(
      height: 132,
      width: 132,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: hasImage
            ? Image.asset(
                widget.imageUrl!,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.recycling, size: 64, color: _kPrimary),
              )
            : const Icon(Icons.recycling, size: 64, color: _kPrimary),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final double topInset = MediaQuery.of(context).padding.top;

    return Padding(
      padding: EdgeInsets.fromLTRB(24, topInset + 32, 24, 28),
      child: Column(
        children: [
          _buildLogo(),
          const SizedBox(height: 20),
          Text(
            widget.name ?? 'Clean Kathmandu',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: _kText,
            ),
          ),
          const SizedBox(height: 6),
          FutureBuilder<String>(
            future: appVersionFuture,
            builder: (context, snapshot) {
              final String version = snapshot.data == null
                  ? ''
                  : ' • v${snapshot.data}';
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _kPrimary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: _kPrimary.withValues(alpha: 0.25)),
                ),
                child: Text(
                  'Customer App$version',
                  style: const TextStyle(
                    color: _kPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWardField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: wardController,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          style: const TextStyle(fontSize: 17),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: _inputDecoration(
            label: 'Ward Number',
            icon: Icons.location_city_outlined,
          ),
          onChanged: _updateClusterFromWard,
        ),
        // Shows the matched cluster so the user knows the ward was recognised.
        // ValueListenableBuilder<TextEditingValue>(
        //   valueListenable: clientCodeController,
        //   builder: (context, value, _) {
        //     if (value.text.isEmpty) return const SizedBox.shrink();
        //     return Padding(
        //       padding: const EdgeInsets.only(top: 8, left: 4),
        //       child: Row(
        //         children: [
        //           Icon(
        //             Icons.check_circle,
        //             size: 18,
        //             color: Colors.green.shade600,
        //           ),
        //           const SizedBox(width: 6),
        //           Text(
        //             'Cluster: ${value.text}',
        //             style: TextStyle(
        //               fontSize: 14,
        //               color: Colors.green.shade700,
        //               fontWeight: FontWeight.w600,
        //             ),
        //           ),
        //         ],
        //       ),
        //     );
        //   },
        // ),
      ],
    );
  }

  /// Same height, width and corner radius as the text boxes.
  Widget _buildLoginButton(bool isLoading) {
    return SizedBox(
      width: double.infinity,
      height: _fieldHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _kPrimary,
          disabledBackgroundColor: _kPrimary.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_fieldRadius),
          ),
        ),
        onPressed: isLoading ? null : _login,
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.8,
                ),
              )
            : const Text(
                'Log in',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomerAuthBloc, CustomerAuthState>(
      listener: (context, state) {
        if (state is CustomerAuthSuccess) {
          final auth = state.auth;

          if (auth.otpCode == '123123') {
            // Direct login: save the complete session.
            context.read<CustomerAuthBloc>().add(
              CustomerSaveSessionRequested(auth: auth, login: state.login),
            );
          } else {
            // OTP verification required.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    OTPView(otp: auth.otpCode, accessToken: auth.accessToken),
              ),
            );
          }
        }

        if (state is CustomerSessionSaved) {
          _loadCustomerDataAndNavigate();
        }

        if (state is CustomerLoggedOut) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const NavigationBarPage()),
            (route) => false,
          );
        }

        if (state is CustomerAuthFailure) {
          showCustomSnackBar(context, state.message, title: 'Error');
        }
      },
      builder: (context, state) {
        final bool isLoading =
            state is CustomerAuthLoading || state is CustomerSessionSaving;

        final bool showBack =
            widget.name != 'Clean Nepal' && AppString.clientCode.isEmpty;

        return Scaffold(
          backgroundColor: Colors.white,
          body: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                    child: Form(
                      key: globalFormKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome back',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: _kText,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppString.signInPageSubTitle,
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 15,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Simple container around the fields and button
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (AppString.clientCode.isEmpty) ...[
                                  _buildWardField(),
                                  const SizedBox(height: 18),
                                ],

                                TextFormField(
                                  controller: cardController,
                                  keyboardType: TextInputType.name,
                                  textInputAction: TextInputAction.next,
                                  style: const TextStyle(fontSize: 17),
                                  decoration: _inputDecoration(
                                    label: 'Card Number',
                                    icon: Icons.credit_card_outlined,
                                  ),
                                ),
                                const SizedBox(height: 18),

                                TextFormField(
                                  controller: phoneController,
                                  keyboardType: TextInputType.phone,
                                  textInputAction: TextInputAction.done,
                                  style: const TextStyle(fontSize: 17),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onFieldSubmitted: (_) {
                                    if (!isLoading) _login();
                                  },
                                  decoration: _inputDecoration(
                                    label: 'Mobile Number',
                                    icon: Icons.phone_android_outlined,
                                  ),
                                ),
                                const SizedBox(height: 26),

                                _buildLoginButton(isLoading),
                              ],
                            ),
                          ),

                          // if (showBack) ...[
                          //   const SizedBox(height: 12),
                          //   SizedBox(
                          //     width: double.infinity,
                          //     height: 52,
                          //     child: TextButton.icon(
                          //       onPressed: () {
                          //         Navigator.pushReplacement(
                          //           context,
                          //           MaterialPageRoute(
                          //             builder: (_) => const NavigationBarPage(),
                          //           ),
                          //         );
                          //       },
                          //       icon: const Icon(Icons.arrow_back, size: 20),
                          //       label: const Text(
                          //         'पछाडी जानुहोस्',
                          //         style: TextStyle(fontSize: 16),
                          //       ),
                          //       style: TextButton.styleFrom(
                          //         foregroundColor: Colors.black54,
                          //       ),
                          //     ),
                          //   ),
                          // ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
