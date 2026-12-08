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
/// [CustomerFeedbackListPage]
class CustomerFeedbackListRoute
    extends PageRouteInfo<CustomerFeedbackListRouteArgs> {
  CustomerFeedbackListRoute({
    Key? key,
    required List<CustomerFeedbackEntity> feedback,
    List<PageRouteInfo>? children,
  }) : super(
         CustomerFeedbackListRoute.name,
         args: CustomerFeedbackListRouteArgs(key: key, feedback: feedback),
         initialChildren: children,
       );

  static const String name = 'CustomerFeedbackListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CustomerFeedbackListRouteArgs>();
      return CustomerFeedbackListPage(key: args.key, feedback: args.feedback);
    },
  );
}

class CustomerFeedbackListRouteArgs {
  const CustomerFeedbackListRouteArgs({this.key, required this.feedback});

  final Key? key;

  final List<CustomerFeedbackEntity> feedback;

  @override
  String toString() {
    return 'CustomerFeedbackListRouteArgs{key: $key, feedback: $feedback}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CustomerFeedbackListRouteArgs) return false;
    return key == other.key &&
        const ListEquality<CustomerFeedbackEntity>().equals(
          feedback,
          other.feedback,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^
      const ListEquality<CustomerFeedbackEntity>().hash(feedback);
}

/// generated route for
/// [CustomerWasteRequestListPage]
class CustomerWasteRequestListRoute
    extends PageRouteInfo<CustomerWasteRequestListRouteArgs> {
  CustomerWasteRequestListRoute({
    Key? key,
    required List<WasteRequestEntity> requests,
    List<PageRouteInfo>? children,
  }) : super(
         CustomerWasteRequestListRoute.name,
         args: CustomerWasteRequestListRouteArgs(key: key, requests: requests),
         initialChildren: children,
       );

  static const String name = 'CustomerWasteRequestListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CustomerWasteRequestListRouteArgs>();
      return CustomerWasteRequestListPage(
        key: args.key,
        requests: args.requests,
      );
    },
  );
}

class CustomerWasteRequestListRouteArgs {
  const CustomerWasteRequestListRouteArgs({this.key, required this.requests});

  final Key? key;

  final List<WasteRequestEntity> requests;

  @override
  String toString() {
    return 'CustomerWasteRequestListRouteArgs{key: $key, requests: $requests}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CustomerWasteRequestListRouteArgs) return false;
    return key == other.key &&
        const ListEquality<WasteRequestEntity>().equals(
          requests,
          other.requests,
        );
  }

  @override
  int get hashCode =>
      key.hashCode ^ const ListEquality<WasteRequestEntity>().hash(requests);
}

/// generated route for
/// [FeedbackPage]
class FeedbackRoute extends PageRouteInfo<FeedbackRouteArgs> {
  FeedbackRoute({
    Key? key,
    String? clientCode,
    String companyName = '',
    String companyAddress = '',
    String companyPhone = '',
    String customerName = '',
    String cardNo = '',
    List<PageRouteInfo>? children,
  }) : super(
         FeedbackRoute.name,
         args: FeedbackRouteArgs(
           key: key,
           clientCode: clientCode,
           companyName: companyName,
           companyAddress: companyAddress,
           companyPhone: companyPhone,
           customerName: customerName,
           cardNo: cardNo,
         ),
         initialChildren: children,
       );

  static const String name = 'FeedbackRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FeedbackRouteArgs>(
        orElse: () => const FeedbackRouteArgs(),
      );
      return FeedbackPage(
        key: args.key,
        clientCode: args.clientCode,
        companyName: args.companyName,
        companyAddress: args.companyAddress,
        companyPhone: args.companyPhone,
        customerName: args.customerName,
        cardNo: args.cardNo,
      );
    },
  );
}

class FeedbackRouteArgs {
  const FeedbackRouteArgs({
    this.key,
    this.clientCode,
    this.companyName = '',
    this.companyAddress = '',
    this.companyPhone = '',
    this.customerName = '',
    this.cardNo = '',
  });

  final Key? key;

  final String? clientCode;

  final String companyName;

  final String companyAddress;

  final String companyPhone;

  final String customerName;

  final String cardNo;

  @override
  String toString() {
    return 'FeedbackRouteArgs{key: $key, clientCode: $clientCode, companyName: $companyName, companyAddress: $companyAddress, companyPhone: $companyPhone, customerName: $customerName, cardNo: $cardNo}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FeedbackRouteArgs) return false;
    return key == other.key &&
        clientCode == other.clientCode &&
        companyName == other.companyName &&
        companyAddress == other.companyAddress &&
        companyPhone == other.companyPhone &&
        customerName == other.customerName &&
        cardNo == other.cardNo;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      clientCode.hashCode ^
      companyName.hashCode ^
      companyAddress.hashCode ^
      companyPhone.hashCode ^
      customerName.hashCode ^
      cardNo.hashCode;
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
/// [KmcGpsLocationPage]
class KmcGpsLocationRoute extends PageRouteInfo<void> {
  const KmcGpsLocationRoute({List<PageRouteInfo>? children})
    : super(KmcGpsLocationRoute.name, initialChildren: children);

  static const String name = 'KmcGpsLocationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const KmcGpsLocationPage();
    },
  );
}

/// generated route for
/// [NavigationBarPage]
class NavigationBarRoute extends PageRouteInfo<NavigationBarRouteArgs> {
  NavigationBarRoute({
    Key? key,
    int initialIndex = 0,
    List<PageRouteInfo>? children,
  }) : super(
         NavigationBarRoute.name,
         args: NavigationBarRouteArgs(key: key, initialIndex: initialIndex),
         initialChildren: children,
       );

  static const String name = 'NavigationBarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NavigationBarRouteArgs>(
        orElse: () => const NavigationBarRouteArgs(),
      );
      return NavigationBarPage(key: args.key, initialIndex: args.initialIndex);
    },
  );
}

class NavigationBarRouteArgs {
  const NavigationBarRouteArgs({this.key, this.initialIndex = 0});

  final Key? key;

  final int initialIndex;

  @override
  String toString() {
    return 'NavigationBarRouteArgs{key: $key, initialIndex: $initialIndex}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NavigationBarRouteArgs) return false;
    return key == other.key && initialIndex == other.initialIndex;
  }

  @override
  int get hashCode => key.hashCode ^ initialIndex.hashCode;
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
    String companyName = '',
    String companyAddress = '',
    String companyPhone = '',
    String customerName = '',
    int selectedIndex = 3,
    List<PageRouteInfo>? children,
  }) : super(
         WasteCollectionRequestRoute.name,
         args: WasteCollectionRequestRouteArgs(
           key: key,
           cardNo: cardNo,
           companyName: companyName,
           companyAddress: companyAddress,
           companyPhone: companyPhone,
           customerName: customerName,
           selectedIndex: selectedIndex,
         ),
         initialChildren: children,
       );

  static const String name = 'WasteCollectionRequestRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WasteCollectionRequestRouteArgs>(
        orElse: () => const WasteCollectionRequestRouteArgs(),
      );
      return WasteCollectionRequestPage(
        key: args.key,
        cardNo: args.cardNo,
        companyName: args.companyName,
        companyAddress: args.companyAddress,
        companyPhone: args.companyPhone,
        customerName: args.customerName,
        selectedIndex: args.selectedIndex,
      );
    },
  );
}

class WasteCollectionRequestRouteArgs {
  const WasteCollectionRequestRouteArgs({
    this.key,
    this.cardNo = '',
    this.companyName = '',
    this.companyAddress = '',
    this.companyPhone = '',
    this.customerName = '',
    this.selectedIndex = 3,
  });

  final Key? key;

  final String cardNo;

  final String companyName;

  final String companyAddress;

  final String companyPhone;

  final String customerName;

  final int selectedIndex;

  @override
  String toString() {
    return 'WasteCollectionRequestRouteArgs{key: $key, cardNo: $cardNo, companyName: $companyName, companyAddress: $companyAddress, companyPhone: $companyPhone, customerName: $customerName, selectedIndex: $selectedIndex}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WasteCollectionRequestRouteArgs) return false;
    return key == other.key &&
        cardNo == other.cardNo &&
        companyName == other.companyName &&
        companyAddress == other.companyAddress &&
        companyPhone == other.companyPhone &&
        customerName == other.customerName &&
        selectedIndex == other.selectedIndex;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      cardNo.hashCode ^
      companyName.hashCode ^
      companyAddress.hashCode ^
      companyPhone.hashCode ^
      customerName.hashCode ^
      selectedIndex.hashCode;
}

/// generated route for
/// [WasteRequestScreenPublic]
class WasteRequestRoutePublic
    extends PageRouteInfo<WasteRequestRoutePublicArgs> {
  WasteRequestRoutePublic({
    Key? key,
    void Function(int)? onNavigate,
    List<PageRouteInfo>? children,
  }) : super(
         WasteRequestRoutePublic.name,
         args: WasteRequestRoutePublicArgs(key: key, onNavigate: onNavigate),
         initialChildren: children,
       );

  static const String name = 'WasteRequestRoutePublic';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WasteRequestRoutePublicArgs>(
        orElse: () => const WasteRequestRoutePublicArgs(),
      );
      return WasteRequestScreenPublic(
        key: args.key,
        onNavigate: args.onNavigate,
      );
    },
  );
}

class WasteRequestRoutePublicArgs {
  const WasteRequestRoutePublicArgs({this.key, this.onNavigate});

  final Key? key;

  final void Function(int)? onNavigate;

  @override
  String toString() {
    return 'WasteRequestRoutePublicArgs{key: $key, onNavigate: $onNavigate}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WasteRequestRoutePublicArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}
