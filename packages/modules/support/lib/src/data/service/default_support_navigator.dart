import 'package:core/core.dart';
import 'package:support/support.dart';

class DefaultSupportNavigator extends SupportNavigator {
   DefaultSupportNavigator(super.router);

   @override
   Future<void> navigateToSupportScreen({
     NavigationType type = NavigationType.push,
   }) async {
     await navigateTo(
       SupportRoute(),
       type: type,
     );
   }
}