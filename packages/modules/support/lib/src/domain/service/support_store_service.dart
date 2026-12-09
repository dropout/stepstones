import 'package:core/core.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/failure/support_failure.dart';

/// The app store purchases behind supporting the app.
abstract interface class SupportStoreService {
  /// Returns the tips and the monthly subscription on sale; empty when none are set up.
  Future<Result<List<SupportProductEntity>, LoadProductsFailure>> getProducts();

  /// Buys a product returned by [getProducts] and returns the updated status.
  Future<Result<SupporterStatusEntity, PurchaseFailure>> purchase(String productId);

  /// Restores purchases made with the current store account and returns the updated status.
  Future<Result<SupporterStatusEntity, RestoreFailure>> restorePurchases();

  /// Emits the current status, then every change.
  Stream<SupporterStatusEntity> get supporterStatusStream;

  /// Links purchases to [userId] so they follow the account across devices and reinstalls.
  Future<void> identify(String userId);

  /// Unlinks the signed-out account from later purchases.
  Future<void> forget();
}
