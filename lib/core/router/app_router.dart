import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/features/auth/presentation/pages/customer_login_page.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/team_member_detail.dart';
import 'package:mero_din_app/features/customer/domain/entities/customer_feedback_entity.dart';
import 'package:mero_din_app/features/customer/domain/entities/waste_request_entity.dart';
import 'package:mero_din_app/features/customer/presentation/pages/customer_dashboard_page.dart';
import 'package:mero_din_app/features/customer/presentation/pages/customer_waste_request_list_page.dart';
import 'package:mero_din_app/features/customer/presentation/pages/feedback_list_page.dart'
    hide CustomerWasteRequestListPage;
import 'package:mero_din_app/features/customer/presentation/pages/feedback_page.dart';
import 'package:mero_din_app/features/customer/presentation/pages/kmc_gps_location_page.dart';
import 'package:mero_din_app/features/customer/presentation/pages/waste_collection_request_page.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/feedback_page_public.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/waste_request_screen.dart';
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
    AutoRoute(path: '/TeamMemberDetail', page: TeamMemberDetailRoute.page),
    AutoRoute(path: '/CleanKathmandu', page: CleanKathmanduRoute.page),
    AutoRoute(page: ActivityDetailRoute.page),
    AutoRoute(path: '/customer-dashboard', page: CustomerDashboardRoute.page),
    AutoRoute(path: '/customer-login', page: SignInRoute2.page),
    AutoRoute(page: FeedbackRoutePublic.page),
    AutoRoute(page: WasteRequestRoutePublic.page),
    AutoRoute(
      path: '/waste-collection-request',
      page: WasteCollectionRequestRoute.page,
    ),
    AutoRoute(
      path: '/customer-feedback-list',
      page: CustomerFeedbackListRoute.page,
    ),

    AutoRoute(
      path: '/customer-waste-request-list',
      page: CustomerWasteRequestListRoute.page,
    ),

    AutoRoute(path: '/customer-feedback', page: FeedbackRoute.page),
    AutoRoute(
  page: KmcGpsLocationRoute.page,
),
  ];
}
