import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/bloc/calendar_cubit.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/router/router_helper.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
// import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/bloc/customer_auth_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/customer_dashboard_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/kmc_gps/gps_location_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/vehicle_history/vehicle_history_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/waste_collection/waste_collection_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/waste_collection_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/bloc/activity_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/bloc/clean_kathmandu_bloc.dart';
import 'package:mero_din_app/injection_container.dart';
import 'package:app_links/app_links.dart';
// import 'package:mero_din_app/splash_screen.dart';

import 'package:flutter_quill/flutter_quill.dart';

// final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appRouter = AppRouter();

  RouterHelper.router = appRouter;
  await init();
  runApp(MyApp(router: appRouter));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.router});
  final AppRouter router;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppLinks _appLinks;
  StreamSubscription<Uri>? _sub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initDeepLinks();
    });
  }

  Future<void> _initDeepLinks() async {
    _appLinks = AppLinks();

    try {
      final Uri? initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        debugPrint('Initial deep link: $initialLink');
        _handleLink(initialLink);
      }

      _sub = _appLinks.uriLinkStream.listen(
        (uri) {
          debugPrint(' Deep link received while app running: $uri');
          _handleLink(uri);
        },
        onError: (err) {
          debugPrint(' Deep link error: $err');
        },
      );
    } catch (e) {
      debugPrint(' Failed to init deep links: $e');
    }
  }

  void _handleLink(Uri uri) {
    if (uri.host == 'dashboard' || uri.path == '/dashboard') {
      debugPrint(' Navigating to DashboardRoute');
      // widget.router.replace(const DashboardRoute());
    } else {
      debugPrint(' Unknown deep link: ${uri.toString()}');
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider<CalendarCubit>(create: (_) => CalendarCubit()),
        BlocProvider(create: (_) => sl<CleanKathmanduBloc>()),
        BlocProvider<ActivityBloc>(create: (_) => sl<ActivityBloc>()),
        BlocProvider(create: (_) => sl<FeedbackPublicBloc>()),
        BlocProvider(create: (_) => sl<WasteCollectionPublicBloc>()),
        BlocProvider(create: (_) => sl<CustomerAuthBloc>()),
        BlocProvider(create: (_) => sl<CustomerDashboardBloc>()),
        BlocProvider(create: (_) => sl<WasteCollectionBloc>()),
        BlocProvider(create: (_) => sl<FeedbackBloc>()),
        BlocProvider(create: (_) => sl<VehicleHistoryBloc>()),
        BlocProvider(create: (_) => sl<GpsLocationBloc>()),
      ],
      child: MaterialApp.router(
        title: 'BLoC Clean Calendar',
        theme: AppTheme.lightEnglishTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [FlutterQuillLocalizations.delegate],
        routerDelegate: widget.router.delegate(),
        routeInformationParser: widget.router.defaultRouteParser(),

        // home: const SplashScreen(),
      ),
    );
  }
}
