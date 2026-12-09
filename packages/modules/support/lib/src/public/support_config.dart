/// RevenueCat setup for one app flavor.
///
/// An empty API key leaves purchases off on that platform, e.g. for a flavor without a RevenueCat app yet.
class const SupportConfig({
  /// RevenueCat public SDK key of the App Store app (`appl_...`).
  required final String appleApiKey,

  /// RevenueCat public SDK key of the Play Store app (`goog_...`).
  required final String googleApiKey,

  /// Offering whose packages are the one-time tips.
  final String tipsOfferingId = 'tips',

  /// Offering whose monthly package is the supporter subscription.
  final String supporterOfferingId = 'supporter',

  /// Entitlement the supporter subscription grants.
  final String supporterEntitlementId = 'supporter',
});
