import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/pages/remainder_info_page.dart';
import 'package:mero_din_app/features/auth/presentation/pages/login_screen.dart';
import 'package:mero_din_app/features/auth/presentation/pages/signup_screen.dart';
import 'package:mero_din_app/features/calls/presentation/pages/call_page.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/pages/team_member_detail.dart';
import 'package:mero_din_app/features/dashboards/pages/dashboard_screen.dart';
import 'package:mero_din_app/features/dashboards/widgets/calender_navigationbar.dart';
import 'package:mero_din_app/features/event/presentation/pages/event_page.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:mero_din_app/features/holidays/presentation/pages/standard_date_details.dart';
import 'package:mero_din_app/features/home_screen/Presentation/pages/home_page.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/pages/meeting_detail.dart';
import 'package:mero_din_app/features/meeting/presentation/pages/meeting_page.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/presentation/pages/notes_detail.dart';
import 'package:mero_din_app/features/notes/presentation/pages/notes_page.dart';
import 'package:mero_din_app/features/phoneCallLogs/presentation/pages/call_log_page.dart';
import 'package:mero_din_app/features/profile/presentation/pages/user_profile.dart';
import 'package:mero_din_app/features/schedule/presentation/pages/schedule_page.dart';
import 'package:mero_din_app/features/taskmanager/presentation/pages/taskmanager_page.dart';
import 'package:mero_din_app/features/teamMembers/presentation/pages/member_info_page.dart';

import '../../splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page|Screen|Bar,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/', page: SplashRoute.page, initial: true),
    AutoRoute(path: '/dashboard', page: DashboardRoute.page),
    AutoRoute(path: '/home', page: HomeRoute.page),
    AutoRoute(path: '/Login', page: LoginRoute.page),
    AutoRoute(path: '/SignUp', page: SignUpRoute.page),
    AutoRoute(path: '/Meeting', page: MeetingRoute.page),
    AutoRoute(path: '/Event', page: EventRoute.page),
    AutoRoute(path: '/Schedule', page: ScheduleRoute.page),
    AutoRoute(path: '/Calls', page: CallsRoute.page),
    AutoRoute(path: '/ReminderInfo', page: RemainderInfoRoute.page),
    AutoRoute(
      path: '/StandardDateDetails',
      page: StandardDateDetailsRoute.page,
    ),
    AutoRoute(path: '/calendarNavigation', page: CalenderNavigationRoute.page),
    AutoRoute(path: '/MembersInfo', page: MembersInfoRoute.page),

    AutoRoute(path: '/TeamMemberDetail', page: TeamMemberDetailRoute.page),
    AutoRoute(path: '/MeetingDetail', page: MeetingDetailRoute.page),
    AutoRoute(path: '/UserProfile', page: UserProfileRoute.page),
    AutoRoute(path: '/PhoneCallLog', page: PhoneCallLogRoute.page),
    AutoRoute(path: '/Notes', page: NotesRoute.page),
    AutoRoute(path: '/NotesDetailPage', page: NotesDetailRoute.page),
    AutoRoute(path: '/TaskManager', page: TaskmanagerRoute.page),
  ];
}
