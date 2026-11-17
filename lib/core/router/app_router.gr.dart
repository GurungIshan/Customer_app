// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [CleanKathmanduScreen]
class CleanKathmanduRoute extends PageRouteInfo<void> {
  const CleanKathmanduRoute({List<PageRouteInfo>? children})
      : super(CleanKathmanduRoute.name, initialChildren: children);

  static const String name = 'CleanKathmanduRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CleanKathmanduScreen();
    },
  );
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
/// [TaskmanagerPage]
// class TaskmanagerRoute extends PageRouteInfo<TaskmanagerRouteArgs> {
//   TaskmanagerRoute({
//     Key? key,
//     CurrentTeamInfoEntity? currentTeamInfo,
//     List<PageRouteInfo>? children,
//   }) : super(
//          TaskmanagerRoute.name,
//          args: TaskmanagerRouteArgs(key: key, currentTeamInfo: currentTeamInfo),
//          initialChildren: children,
//        );

//   static const String name = 'TaskmanagerRoute';

//   static PageInfo page = PageInfo(
//     name,
//     builder: (data) {
//       final args = data.argsAs<TaskmanagerRouteArgs>(
//         orElse: () => const TaskmanagerRouteArgs(),
//       );
//       return TaskmanagerPage(
//         key: args.key,
//         currentTeamInfo: args.currentTeamInfo,
//       );
//     },
//   );
// }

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
