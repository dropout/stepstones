import 'package:purchases_flutter/purchases_flutter.dart';

/// Instance wrapper around the static RevenueCat SDK, so services can be tested with a mock.
class RevenueCatClient {
  const RevenueCatClient();

  Future<void> configure(String apiKey) => Purchases.configure(PurchasesConfiguration(apiKey));

  Future<Offerings> getOfferings() => Purchases.getOfferings();

  Future<PurchaseResult> purchasePackage(Package package) => Purchases.purchase(PurchaseParams.package(package));

  Future<CustomerInfo> getCustomerInfo() => Purchases.getCustomerInfo();

  Future<CustomerInfo> restorePurchases() => Purchases.restorePurchases();

  Future<LogInResult> logIn(String appUserId) => Purchases.logIn(appUserId);

  Future<CustomerInfo> logOut() => Purchases.logOut();

  Future<bool> get isAnonymous => Purchases.isAnonymous;

  void addCustomerInfoUpdateListener(CustomerInfoUpdateListener listener) =>
      Purchases.addCustomerInfoUpdateListener(listener);

  void removeCustomerInfoUpdateListener(CustomerInfoUpdateListener listener) =>
      Purchases.removeCustomerInfoUpdateListener(listener);
}
