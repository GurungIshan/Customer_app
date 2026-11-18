import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/features/auth/presentation/pages/login_screen.dart';
import 'package:mero_din_app/features/auth/presentation/pages/signup_screen.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/team_member_detail.dart';
import 'package:mero_din_app/features/home_screen/Presentation/pages/home_page.dart';
import 'package:mero_din_app/features/welcome_screen/domain/entities/activity_entity.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/activity_detail_screen.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/activity_page.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/clean_kathmandu_screen.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/navigation_bar.dart';

import '../../splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/', page: SplashRoute.page, initial: true),

    // Main application shell
    AutoRoute(path: '/navigation', page: NavigationBarRoute.page),

    // Other independent routes
    AutoRoute(path: '/home', page: HomeRoute.page),
    AutoRoute(path: '/Login', page: LoginRoute.page),
    AutoRoute(path: '/SignUp', page: SignUpRoute.page),
    AutoRoute(path: '/TeamMemberDetail', page: TeamMemberDetailRoute.page),
    AutoRoute(path: '/CleanKathmandu', page: CleanKathmanduRoute.page),
    AutoRoute(page: ActivityDetailRoute.page),
  ];
}
