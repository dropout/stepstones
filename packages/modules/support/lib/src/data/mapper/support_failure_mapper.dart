import 'package:support/src/domain/failure/support_failure.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

extension SupportFailureFromException on Exception {
  PurchasesErrorCode? get _errorCode => switch (this) {
    final PlatformException e => PurchasesErrorHelper.getErrorCode(e),
    _ => null,
  };

  bool get _isStoreUnavailable => switch (_errorCode) {
    PurchasesErrorCode.networkError ||
    PurchasesErrorCode.offlineConnectionError ||
    PurchasesErrorCode.storeProblemError ||
    PurchasesErrorCode.productNotAvailableForPurchaseError ||
    PurchasesErrorCode.productRequestTimeout ||
    PurchasesErrorCode.configurationError => true,
    // Store-side conditions the user can't fix in the app, not bugs.
    PurchasesErrorCode.purchaseInvalidError ||
    PurchasesErrorCode.ineligibleError ||
    PurchasesErrorCode.receiptAlreadyInUseError => true,
    _ => false,
  };

  LoadProductsFailure toLoadProductsFailure() =>
      _isStoreUnavailable ? const StoreUnavailable() : UnknownSupportFailure(this);

  RestoreFailure toRestoreFailure() => _isStoreUnavailable ? const StoreUnavailable() : UnknownSupportFailure(this);

  PurchaseFailure toPurchaseFailure() {
    if (_isStoreUnavailable) return const StoreUnavailable();
    return switch (_errorCode) {
      PurchasesErrorCode.purchaseCancelledError => const PurchaseCancelled(),
      PurchasesErrorCode.paymentPendingError => const PurchasePending(),
      PurchasesErrorCode.purchaseNotAllowedError ||
      PurchasesErrorCode.insufficientPermissionsError => const PurchaseNotAllowed(),
      _ => UnknownSupportFailure(this),
    };
  }
}
