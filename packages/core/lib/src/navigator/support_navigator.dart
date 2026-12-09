import 'package:core/src/navigator/base_navigator.dart';

abstract class SupportNavigator extends BaseNavigator {
  SupportNavigator(super.router);

  Future<void> navigateToSupportScreen({
    NavigationType type = NavigationType.push,
  });
}
