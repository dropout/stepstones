import 'package:support/src/data/mapper/support_failure_mapper.dart';
import 'package:support/src/domain/failure/support_failure.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// The SDK reports errors as a [PlatformException] whose code is the enum index.
PlatformException _sdkError(PurchasesErrorCode code) => PlatformException(code: '${code.index}');

void main() {
  group('toPurchaseFailure', () {
    final expectations = <PurchasesErrorCode, PurchaseFailure>{
      PurchasesErrorCode.purchaseCancelledError: const PurchaseCancelled(),
      PurchasesErrorCode.paymentPendingError: const PurchasePending(),
      PurchasesErrorCode.purchaseNotAllowedError: const PurchaseNotAllowed(),
      PurchasesErrorCode.insufficientPermissionsError: const PurchaseNotAllowed(),
      PurchasesErrorCode.networkError: const StoreUnavailable(),
      PurchasesErrorCode.offlineConnectionError: const StoreUnavailable(),
      PurchasesErrorCode.storeProblemError: const StoreUnavailable(),
      PurchasesErrorCode.productNotAvailableForPurchaseError: const StoreUnavailable(),
      PurchasesErrorCode.productRequestTimeout: const StoreUnavailable(),
      PurchasesErrorCode.configurationError: const StoreUnavailable(),
    };

    for (final MapEntry(key: code, value: failure) in expectations.entries) {
      test('maps $code to ${failure.runtimeType}', () {
        expect(_sdkError(code).toPurchaseFailure(), failure);
      });
    }

    test('keeps any other SDK error as the unknown cause', () {
      final error = _sdkError(PurchasesErrorCode.invalidReceiptError);
      expect(error.toPurchaseFailure(), isA<UnknownSupportFailure>().having((f) => f.cause, 'cause', error));
    });

    test('keeps a non-SDK exception as the unknown cause', () {
      final error = Exception('boom');
      expect(error.toPurchaseFailure(), isA<UnknownSupportFailure>().having((f) => f.cause, 'cause', error));
    });
  });

  group('toLoadProductsFailure and toRestoreFailure', () {
    test('map connectivity problems to StoreUnavailable', () {
      final error = _sdkError(PurchasesErrorCode.networkError);
      expect(error.toLoadProductsFailure(), const StoreUnavailable());
      expect(error.toRestoreFailure(), const StoreUnavailable());
    });

    test('keep a cancelled restore as unknown, since restore has no sheet to cancel', () {
      final error = _sdkError(PurchasesErrorCode.purchaseCancelledError);
      expect(error.toRestoreFailure(), isA<UnknownSupportFailure>());
    });
  });
}
