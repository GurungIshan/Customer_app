// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CalenderNavigationBar]
class CalenderNavigationRoute
    extends PageRouteInfo<CalenderNavigationRouteArgs> {
  CalenderNavigationRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         CalenderNavigationRoute.name,
         args: CalenderNavigationRouteArgs(
           key: key,
           currentTeamInfo: currentTeamInfo,
         ),
         initialChildren: children,
       );

  static const String name = 'CalenderNavigationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CalenderNavigationRouteArgs>();
      return CalenderNavigationBar(
        key: args.key,
        currentTeamInfo: args.currentTeamInfo,
      );
    },
  );
}

class CalenderNavigationRouteArgs {
  const CalenderNavigationRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'CalenderNavigationRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CalenderNavigationRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [CallsPage]
class CallsRoute extends PageRouteInfo<CallsRouteArgs> {
  CallsRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         CallsRoute.name,
         args: CallsRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'CallsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CallsRouteArgs>();
      return CallsPage(key: args.key, currentTeamInfo: args.currentTeamInfo);
    },
  );
}

class CallsRouteArgs {
  const CallsRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'CallsRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CallsRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [EventPage]
class EventRoute extends PageRouteInfo<EventRouteArgs> {
  EventRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         EventRoute.name,
         args: EventRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'EventRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EventRouteArgs>();
      return EventPage(key: args.key, currentTeamInfo: args.currentTeamInfo);
    },
  );
}

class EventRouteArgs {
  const EventRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'EventRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EventRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomePage();
    },
  );
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginPage();
    },
  );
}

/// generated route for
/// [MeetingDetailPage]
class MeetingDetailRoute extends PageRouteInfo<MeetingDetailRouteArgs> {
  MeetingDetailRoute({
    Key? key,
    required MeetingEntity meetingEntity,
    List<PageRouteInfo>? children,
  }) : super(
         MeetingDetailRoute.name,
         args: MeetingDetailRouteArgs(key: key, meetingEntity: meetingEntity),
         initialChildren: children,
       );

  static const String name = 'MeetingDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MeetingDetailRouteArgs>();
      return MeetingDetailPage(
        key: args.key,
        meetingEntity: args.meetingEntity,
      );
    },
  );
}

class MeetingDetailRouteArgs {
  const MeetingDetailRouteArgs({this.key, required this.meetingEntity});

  final Key? key;

  final MeetingEntity meetingEntity;

  @override
  String toString() {
    return 'MeetingDetailRouteArgs{key: $key, meetingEntity: $meetingEntity}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MeetingDetailRouteArgs) return false;
    return key == other.key && meetingEntity == other.meetingEntity;
  }

  @override
  int get hashCode => key.hashCode ^ meetingEntity.hashCode;
}

/// generated route for
/// [MeetingPage]
class MeetingRoute extends PageRouteInfo<MeetingRouteArgs> {
  MeetingRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         MeetingRoute.name,
         args: MeetingRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'MeetingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MeetingRouteArgs>();
      return MeetingPage(key: args.key, currentTeamInfo: args.currentTeamInfo);
    },
  );
}

class MeetingRouteArgs {
  const MeetingRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'MeetingRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MeetingRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [MembersInfoPage]
class MembersInfoRoute extends PageRouteInfo<MembersInfoRouteArgs> {
  MembersInfoRoute({
    Key? key,
    required CurrentTeamInfoEntity teamMember,
    List<PageRouteInfo>? children,
  }) : super(
         MembersInfoRoute.name,
         args: MembersInfoRouteArgs(key: key, teamMember: teamMember),
         initialChildren: children,
       );

  static const String name = 'MembersInfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MembersInfoRouteArgs>();
      return MembersInfoPage(key: args.key, teamMember: args.teamMember);
    },
  );
}

class MembersInfoRouteArgs {
  const MembersInfoRouteArgs({this.key, required this.teamMember});

  final Key? key;

  final CurrentTeamInfoEntity teamMember;

  @override
  String toString() {
    return 'MembersInfoRouteArgs{key: $key, teamMember: $teamMember}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MembersInfoRouteArgs) return false;
    return key == other.key && teamMember == other.teamMember;
  }

  @override
  int get hashCode => key.hashCode ^ teamMember.hashCode;
}

/// generated route for
/// [NotesDetailPage]
class NotesDetailRoute extends PageRouteInfo<NotesDetailRouteArgs> {
  NotesDetailRoute({
    Key? key,
    required NotesEntity notesEntity,
    List<PageRouteInfo>? children,
  }) : super(
         NotesDetailRoute.name,
         args: NotesDetailRouteArgs(key: key, notesEntity: notesEntity),
         initialChildren: children,
       );

  static const String name = 'NotesDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NotesDetailRouteArgs>();
      return NotesDetailPage(key: args.key, notesEntity: args.notesEntity);
    },
  );
}

class NotesDetailRouteArgs {
  const NotesDetailRouteArgs({this.key, required this.notesEntity});

  final Key? key;

  final NotesEntity notesEntity;

  @override
  String toString() {
    return 'NotesDetailRouteArgs{key: $key, notesEntity: $notesEntity}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NotesDetailRouteArgs) return false;
    return key == other.key && notesEntity == other.notesEntity;
  }

  @override
  int get hashCode => key.hashCode ^ notesEntity.hashCode;
}

/// generated route for
/// [NotesPage]
class NotesRoute extends PageRouteInfo<NotesRouteArgs> {
  NotesRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         NotesRoute.name,
         args: NotesRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'NotesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NotesRouteArgs>();
      return NotesPage(key: args.key, currentTeamInfo: args.currentTeamInfo);
    },
  );
}

class NotesRouteArgs {
  const NotesRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'NotesRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NotesRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [PhoneCallLogPage]
class PhoneCallLogRoute extends PageRouteInfo<void> {
  const PhoneCallLogRoute({List<PageRouteInfo>? children})
    : super(PhoneCallLogRoute.name, initialChildren: children);

  static const String name = 'PhoneCallLogRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PhoneCallLogPage();
    },
  );
}

/// generated route for
/// [RemainderInfoPage]
class RemainderInfoRoute extends PageRouteInfo<RemainderInfoRouteArgs> {
  RemainderInfoRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         RemainderInfoRoute.name,
         args: RemainderInfoRouteArgs(
           key: key,
           currentTeamInfo: currentTeamInfo,
         ),
         initialChildren: children,
       );

  static const String name = 'RemainderInfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<RemainderInfoRouteArgs>();
      return RemainderInfoPage(
        key: args.key,
        currentTeamInfo: args.currentTeamInfo,
      );
    },
  );
}

class RemainderInfoRouteArgs {
  const RemainderInfoRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'RemainderInfoRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RemainderInfoRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [SchedulePage]
class ScheduleRoute extends PageRouteInfo<ScheduleRouteArgs> {
  ScheduleRoute({
    Key? key,
    required CurrentTeamInfoEntity currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         ScheduleRoute.name,
         args: ScheduleRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'ScheduleRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ScheduleRouteArgs>();
      return SchedulePage(key: args.key, currentTeamInfo: args.currentTeamInfo);
    },
  );
}

class ScheduleRouteArgs {
  const ScheduleRouteArgs({this.key, required this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  String toString() {
    return 'ScheduleRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScheduleRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [SignUpPage]
class SignUpRoute extends PageRouteInfo<void> {
  const SignUpRoute({List<PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignUpPage();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [StandardDateDetailsPage]
class StandardDateDetailsRoute
    extends PageRouteInfo<StandardDateDetailsRouteArgs> {
  StandardDateDetailsRoute({
    Key? key,
    required StandardDateEntity standardDateEntity,
    required Color color,
    List<PageRouteInfo>? children,
  }) : super(
         StandardDateDetailsRoute.name,
         args: StandardDateDetailsRouteArgs(
           key: key,
           standardDateEntity: standardDateEntity,
           color: color,
         ),
         initialChildren: children,
       );

  static const String name = 'StandardDateDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StandardDateDetailsRouteArgs>();
      return StandardDateDetailsPage(
        key: args.key,
        standardDateEntity: args.standardDateEntity,
        color: args.color,
      );
    },
  );
}

class StandardDateDetailsRouteArgs {
  const StandardDateDetailsRouteArgs({
    this.key,
    required this.standardDateEntity,
    required this.color,
  });

  final Key? key;

  final StandardDateEntity standardDateEntity;

  final Color color;

  @override
  String toString() {
    return 'StandardDateDetailsRouteArgs{key: $key, standardDateEntity: $standardDateEntity, color: $color}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! StandardDateDetailsRouteArgs) return false;
    return key == other.key &&
        standardDateEntity == other.standardDateEntity &&
        color == other.color;
  }

  @override
  int get hashCode =>
      key.hashCode ^ standardDateEntity.hashCode ^ color.hashCode;
}

/// generated route for
/// [TaskmanagerPage]
class TaskmanagerRoute extends PageRouteInfo<TaskmanagerRouteArgs> {
  TaskmanagerRoute({
    Key? key,
    CurrentTeamInfoEntity? currentTeamInfo,
    List<PageRouteInfo>? children,
  }) : super(
         TaskmanagerRoute.name,
         args: TaskmanagerRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
         initialChildren: children,
       );

  static const String name = 'TaskmanagerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TaskmanagerRouteArgs>(
        orElse: () => const TaskmanagerRouteArgs(),
      );
      return TaskmanagerPage(
        key: args.key,
        currentTeamInfo: args.currentTeamInfo,
      );
    },
  );
}

class TaskmanagerRouteArgs {
  const TaskmanagerRouteArgs({this.key, this.currentTeamInfo});

  final Key? key;

  final CurrentTeamInfoEntity? currentTeamInfo;

  @override
  String toString() {
    return 'TaskmanagerRouteArgs{key: $key, currentTeamInfo: $currentTeamInfo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TaskmanagerRouteArgs) return false;
    return key == other.key && currentTeamInfo == other.currentTeamInfo;
  }

  @override
  int get hashCode => key.hashCode ^ currentTeamInfo.hashCode;
}

/// generated route for
/// [TeamMemberDetailPage]
class TeamMemberDetailRoute extends PageRouteInfo<TeamMemberDetailRouteArgs> {
  TeamMemberDetailRoute({
    Key? key,
    required CurrentTeamInfoEntity teamMember,
    List<PageRouteInfo>? children,
  }) : super(
         TeamMemberDetailRoute.name,
         args: TeamMemberDetailRouteArgs(key: key, teamMember: teamMember),
         initialChildren: children,
       );

  static const String name = 'TeamMemberDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TeamMemberDetailRouteArgs>();
      return TeamMemberDetailPage(key: args.key, teamMember: args.teamMember);
    },
  );
}

class TeamMemberDetailRouteArgs {
  const TeamMemberDetailRouteArgs({this.key, required this.teamMember});

  final Key? key;

  final CurrentTeamInfoEntity teamMember;

  @override
  String toString() {
    return 'TeamMemberDetailRouteArgs{key: $key, teamMember: $teamMember}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TeamMemberDetailRouteArgs) return false;
    return key == other.key && teamMember == other.teamMember;
  }

  @override
  int get hashCode => key.hashCode ^ teamMember.hashCode;
}

/// generated route for
/// [UserProfilePage]
class UserProfileRoute extends PageRouteInfo<void> {
  const UserProfileRoute({List<PageRouteInfo>? children})
    : super(UserProfileRoute.name, initialChildren: children);

  static const String name = 'UserProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const UserProfilePage();
    },
  );
}
