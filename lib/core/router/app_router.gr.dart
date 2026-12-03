// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [ActivityDetailPage]
class ActivityDetailRoute extends PageRouteInfo<ActivityDetailRouteArgs> {
  ActivityDetailRoute({
    Key? key,
    required ActivityEntity activity,
    List<PageRouteInfo>? children,
  }) : super(
         ActivityDetailRoute.name,
         args: ActivityDetailRouteArgs(key: key, activity: activity),
         initialChildren: children,
       );

  static const String name = 'ActivityDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ActivityDetailRouteArgs>();
      return ActivityDetailPage(key: args.key, activity: args.activity);
    },
  );
}

class ActivityDetailRouteArgs {
  const ActivityDetailRouteArgs({this.key, required this.activity});

  final Key? key;

  final ActivityEntity activity;

  @override
  String toString() {
    return 'ActivityDetailRouteArgs{key: $key, activity: $activity}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ActivityDetailRouteArgs) return false;
    return key == other.key && activity == other.activity;
  }

  @override
  int get hashCode => key.hashCode ^ activity.hashCode;
}

/// generated route for
/// [ActivityPage]
class ActivityRoute extends PageRouteInfo<void> {
  const ActivityRoute({List<PageRouteInfo>? children})
    : super(ActivityRoute.name, initialChildren: children);

  static const String name = 'ActivityRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ActivityPage();
    },
  );
}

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
/// [CustomerDashboardPage]
class CustomerDashboardRoute extends PageRouteInfo<void> {
  const CustomerDashboardRoute({List<PageRouteInfo>? children})
    : super(CustomerDashboardRoute.name, initialChildren: children);

  static const String name = 'CustomerDashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CustomerDashboardPage();
    },
  );
}

/// generated route for
/// [FeedbackPagePublic]
class FeedbackRoutePublic extends PageRouteInfo<FeedbackRoutePublicArgs> {
  FeedbackRoutePublic({
    Key? key,
    String? clientCode,
    void Function(int)? onNavigate,
    List<PageRouteInfo>? children,
  }) : super(
         FeedbackRoutePublic.name,
         args: FeedbackRoutePublicArgs(
           key: key,
           clientCode: clientCode,
           onNavigate: onNavigate,
         ),
         initialChildren: children,
       );

  static const String name = 'FeedbackRoutePublic';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FeedbackRoutePublicArgs>(
        orElse: () => const FeedbackRoutePublicArgs(),
      );
      return FeedbackPagePublic(
        key: args.key,
        clientCode: args.clientCode,
        onNavigate: args.onNavigate,
      );
    },
  );
}

class FeedbackRoutePublicArgs {
  const FeedbackRoutePublicArgs({this.key, this.clientCode, this.onNavigate});

  final Key? key;

  final String? clientCode;

  final void Function(int)? onNavigate;

  @override
  String toString() {
    return 'FeedbackRoutePublicArgs{key: $key, clientCode: $clientCode, onNavigate: $onNavigate}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FeedbackRoutePublicArgs) return false;
    return key == other.key && clientCode == other.clientCode;
  }

  @override
  int get hashCode => key.hashCode ^ clientCode.hashCode;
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
/// [NavigationBarPage]
class NavigationBarRoute extends PageRouteInfo<void> {
  const NavigationBarRoute({List<PageRouteInfo>? children})
    : super(NavigationBarRoute.name, initialChildren: children);

  static const String name = 'NavigationBarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NavigationBarPage();
    },
  );
}

/// generated route for
/// [SignInPage2]
class SignInRoute2 extends PageRouteInfo<SignInRoute2Args> {
  SignInRoute2({
    Key? key,
    String? clientCode,
    String? imageUrl,
    String? phoneNumber,
    String? name,
    List<PageRouteInfo>? children,
  }) : super(
         SignInRoute2.name,
         args: SignInRoute2Args(
           key: key,
           clientCode: clientCode,
           imageUrl: imageUrl,
           phoneNumber: phoneNumber,
           name: name,
         ),
         initialChildren: children,
       );

  static const String name = 'SignInRoute2';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SignInRoute2Args>(
        orElse: () => const SignInRoute2Args(),
      );
      return SignInPage2(
        key: args.key,
        clientCode: args.clientCode,
        imageUrl: args.imageUrl,
        phoneNumber: args.phoneNumber,
        name: args.name,
      );
    },
  );
}

class SignInRoute2Args {
  const SignInRoute2Args({
    this.key,
    this.clientCode,
    this.imageUrl,
    this.phoneNumber,
    this.name,
  });

  final Key? key;

  final String? clientCode;

  final String? imageUrl;

  final String? phoneNumber;

  final String? name;

  @override
  String toString() {
    return 'SignInRoute2Args{key: $key, clientCode: $clientCode, imageUrl: $imageUrl, phoneNumber: $phoneNumber, name: $name}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SignInRoute2Args) return false;
    return key == other.key &&
        clientCode == other.clientCode &&
        imageUrl == other.imageUrl &&
        phoneNumber == other.phoneNumber &&
        name == other.name;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      clientCode.hashCode ^
      imageUrl.hashCode ^
      phoneNumber.hashCode ^
      name.hashCode;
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
/// [WasteCollectionRequestPage]
class WasteCollectionRequestRoute
    extends PageRouteInfo<WasteCollectionRequestRouteArgs> {
  WasteCollectionRequestRoute({
    Key? key,
    String cardNo = '',
    List<PageRouteInfo>? children,
  }) : super(
         WasteCollectionRequestRoute.name,
         args: WasteCollectionRequestRouteArgs(key: key, cardNo: cardNo),
         initialChildren: children,
       );

  static const String name = 'WasteCollectionRequestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WasteCollectionRequestRouteArgs>(
        orElse: () => const WasteCollectionRequestRouteArgs(),
      );
      return WasteCollectionRequestPage(key: args.key, cardNo: args.cardNo);
    },
  );
}

class WasteCollectionRequestRouteArgs {
  const WasteCollectionRequestRouteArgs({this.key, this.cardNo = ''});

  final Key? key;

  final String cardNo;

  @override
  String toString() {
    return 'WasteCollectionRequestRouteArgs{key: $key, cardNo: $cardNo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WasteCollectionRequestRouteArgs) return false;
    return key == other.key && cardNo == other.cardNo;
  }

  @override
  int get hashCode => key.hashCode ^ cardNo.hashCode;
}

/// generated route for
/// [WasteRequestScreen]
class WasteRequestPublicRoute extends PageRouteInfo<WasteRequestRouteArgs> {
  WasteRequestPublicRoute({
    Key? key,
    void Function(int)? onNavigate,
    List<PageRouteInfo>? children,
  }) : super(
         WasteRequestPublicRoute.name,
         args: WasteRequestRouteArgs(key: key, onNavigate: onNavigate),
         initialChildren: children,
       );

  static const String name = 'WasteRequestPublicRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WasteRequestRouteArgs>(
        orElse: () => const WasteRequestRouteArgs(),
      );
      return WasteRequestScreen(key: args.key, onNavigate: args.onNavigate);
    },
  );
}

class WasteRequestRouteArgs {
  const WasteRequestRouteArgs({this.key, this.onNavigate});

  final Key? key;

  final void Function(int)? onNavigate;

  @override
  String toString() {
    return 'WasteRequestRouteArgs{key: $key, onNavigate: $onNavigate}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WasteRequestRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}
