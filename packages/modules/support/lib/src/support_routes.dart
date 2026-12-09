import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:core/core.dart';
import 'package:support/src/presentation/widget/support_screen.dart';


part 'support_routes.g.dart';

@TypedGoRoute<SupportRoute>(path: '/support', name: 'SUPPORT')
class SupportRoute extends AuthGuardedRouteData with $SupportRoute {
  const SupportRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SupportScreen();
}

List<RouteBase> $supportRoutes = [
  $supportRoute,
];
