import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

extension SupporterStatusFromCustomerInfo on CustomerInfo {
  SupporterStatusEntity toSupporterStatus({required String entitlementId}) {
    final entitlement = entitlements.all[entitlementId];
    return SupporterStatusEntity(
      hasActiveSubscription: entitlement?.isActive ?? false,
      hasPastSubscription: entitlement != null && !entitlement.isActive,
      // Tips are the only non-subscription products on sale.
      tipCount: nonSubscriptionTransactions.length,
      managementUrl: managementURL,
    );
  }
}
