import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/bloc/calendar_cubit.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/router/router_helper.dart';
import 'package:mero_din_app/core/theme/app_theme.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/bloc/approve_team_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/search_user/search_user_bloc.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_bloc.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:mero_din_app/features/phoneCallLogs/presentation/bloc/call_log_cubit.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_bloc.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_bloc.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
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
      widget.router.replace(const DashboardRoute());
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
        BlocProvider(create: (_) => sl<TeamInfoBloc>()),
        BlocProvider(create: (_) => sl<AuthBloc>()),
        BlocProvider(create: (_) => sl<CurrentTeamInfoBloc>()),
        BlocProvider(create: (_) => sl<UserSearchBloc>()),
        BlocProvider(create: (_) => sl<ApproveTeamBloc>()),
        BlocProvider(create: (_) => sl<ScheduleBloc>()),
        BlocProvider(create: (_) => sl<EventBloc>()),
        BlocProvider(create: (_) => sl<CurrentUserBloc>()),
        BlocProvider(create: (_) => sl<MemberBloc>()),
        BlocProvider(create: (_) => sl<StandardDateBloc>()),
        BlocProvider(create: (_) => sl<MeetingBloc>()),
        BlocProvider(create: (_) => sl<CallLogBloc>()),
        BlocProvider(create: (_) => sl<RemainderInfoBloc>()),
        BlocProvider(create: (_) => sl<UploadBloc>()),
        BlocProvider(create: (_) => sl<NotesBloc>()),
        BlocProvider(create: (_) => sl<ChatBloc>()),
        BlocProvider(create: (_) => sl<AllMessageBloc>()),
        BlocProvider<CalendarCubit>(create: (_) => CalendarCubit()),
        BlocProvider<CallLogCubit>(create: (_) => sl<CallLogCubit>()),
        BlocProvider(create: (_) => sl<TaskmanagerBloc>()),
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
