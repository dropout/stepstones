/// Expected failures of the store operations behind supporting the app.
sealed class SupportFailure;

/// Failures of loading the tips and subscriptions on sale.
sealed class LoadProductsFailure implements SupportFailure;

/// Failures of buying a tip or subscription.
sealed class PurchaseFailure implements SupportFailure;

/// Failures of restoring earlier purchases.
sealed class RestoreFailure implements SupportFailure;

/// The store can't be reached, isn't set up for this build, or refused the request for a store-side reason.
final class const StoreUnavailable() implements LoadProductsFailure, PurchaseFailure, RestoreFailure;

/// The user closed the store's payment sheet.
final class const PurchaseCancelled() implements PurchaseFailure;

/// The payment waits for approval, e.g. Ask to Buy.
final class const PurchasePending() implements PurchaseFailure;

/// Purchases are turned off for this device or account, e.g. by parental controls.
final class const PurchaseNotAllowed() implements PurchaseFailure;

/// Any other store failure; [cause] is kept for crash reports.
final class const UnknownSupportFailure(final Object cause)
    implements LoadProductsFailure, PurchaseFailure, RestoreFailure;
