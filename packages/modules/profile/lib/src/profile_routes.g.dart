// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $onboardingRoute,
  $profileRoute,
  $profileEditRoute,
  $profileDeleteRoute,
  $profileSettingsRoute,
];

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding/:profileId',
  name: 'ONBOARDING',
  hasOverriddenOnExit: false,
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) => OnboardingRoute(
    profileId: state.pathParameters['profileId']!,
    intent:
        _$convertMapValue(
          'intent',
          state.uri.queryParameters,
          _$OnboardingIntentEnumMap._$fromName,
        ) ??
        OnboardingIntent.firstSignIn,
  );

  OnboardingRoute get _self => this as OnboardingRoute;

  @override
  String get location => GoRouteData.$location(
    '/onboarding/${Uri.encodeComponent(_self.profileId)}',
    queryParams: {
      if (_self.intent != OnboardingIntent.firstSignIn)
        'intent': _$OnboardingIntentEnumMap[_self.intent],
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

const _$OnboardingIntentEnumMap = {
  OnboardingIntent.firstSignIn: 'first-sign-in',
  OnboardingIntent.completeProfile: 'complete-profile',
};

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

RouteBase get $profileRoute => GoRouteData.$route(
  path: '/profile/:profileId',
  name: 'PROFILE',
  hasOverriddenOnExit: false,
  factory: $ProfileRoute._fromState,
);

mixin $ProfileRoute on GoRouteData {
  static ProfileRoute _fromState(GoRouterState state) =>
      ProfileRoute(profileId: state.pathParameters['profileId']!);

  ProfileRoute get _self => this as ProfileRoute;

  @override
  String get location =>
      GoRouteData.$location('/profile/${Uri.encodeComponent(_self.profileId)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileEditRoute => GoRouteData.$route(
  path: '/editProfile',
  name: 'EDIT_PROFILE',
  hasOverriddenOnExit: false,
  factory: $ProfileEditRoute._fromState,
);

mixin $ProfileEditRoute on GoRouteData {
  static ProfileEditRoute _fromState(GoRouterState state) =>
      ProfileEditRoute(profileId: state.uri.queryParameters['profile-id']!);

  ProfileEditRoute get _self => this as ProfileEditRoute;

  @override
  String get location => GoRouteData.$location(
    '/editProfile',
    queryParams: {'profile-id': _self.profileId},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileDeleteRoute => GoRouteData.$route(
  path: '/deleteProfile',
  name: 'DELETE_PROFILE',
  hasOverriddenOnExit: false,
  factory: $ProfileDeleteRoute._fromState,
);

mixin $ProfileDeleteRoute on GoRouteData {
  static ProfileDeleteRoute _fromState(GoRouterState state) =>
      ProfileDeleteRoute(profileId: state.uri.queryParameters['profile-id']!);

  ProfileDeleteRoute get _self => this as ProfileDeleteRoute;

  @override
  String get location => GoRouteData.$location(
    '/deleteProfile',
    queryParams: {'profile-id': _self.profileId},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileSettingsRoute => GoRouteData.$route(
  path: '/profileSettings/:profileId',
  name: 'PROFILE_SETTINGS',
  hasOverriddenOnExit: false,
  factory: $ProfileSettingsRoute._fromState,
);

mixin $ProfileSettingsRoute on GoRouteData {
  static ProfileSettingsRoute _fromState(GoRouterState state) =>
      ProfileSettingsRoute(profileId: state.pathParameters['profileId']!);

  ProfileSettingsRoute get _self => this as ProfileSettingsRoute;

  @override
  String get location => GoRouteData.$location(
    '/profileSettings/${Uri.encodeComponent(_self.profileId)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
