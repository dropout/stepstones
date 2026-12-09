// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$supportRoute];

RouteBase get $supportRoute => GoRouteData.$route(
  path: '/support',
  name: 'SUPPORT',
  hasOverriddenOnExit: false,
  factory: $SupportRoute._fromState,
);

mixin $SupportRoute on GoRouteData {
  static SupportRoute _fromState(GoRouterState state) => const SupportRoute();

  @override
  String get location => GoRouteData.$location('/support');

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
