import 'dart:async';

import 'package:core/core.dart';
import 'package:support/src/domain/port/support_auth_port.dart';
import 'package:support/src/domain/service/support_store_service.dart';

/// Keeps the store's customer in step with the signed-in account.
class SupportAccountSyncManager with LoggerMixin {
  final SupportAuthPort authPort;
  final SupportStoreService storeService;
  final CrashlyticsService crashlyticsService;

  StreamSubscription<void>? _subscription;

  SupportAccountSyncManager({
    required this.authPort,
    required this.storeService,
    required this.crashlyticsService,
  });

  /// Idempotent; account changes are applied one at a time, in order.
  void start() {
    _subscription ??= authPort.signedInUserIdStream.distinct().asyncMap(_sync).listen((_) {});
  }

  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  Future<void> _sync(String? userId) async {
    try {
      if (userId == null) {
        await storeService.forget();
      } else {
        await storeService.identify(userId);
      }
    } catch (e, stack) {
      // A failed link only delays cross-device status; it must not stop later syncs.
      crashlyticsService.recordError(
        exception: e,
        stackTrace: stack,
        reason: 'Unable to link the store customer to the signed-in account.',
      );
    }
  }
}
