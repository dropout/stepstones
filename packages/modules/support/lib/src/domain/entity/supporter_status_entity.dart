import 'package:support/src/domain/enum/supporter_level.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'supporter_status_entity.freezed.dart';

/// What the store knows about the user's support; the store is the source of truth.
@freezed
abstract class SupporterStatusEntity with _$SupporterStatusEntity {
  const SupporterStatusEntity._();

  const factory SupporterStatusEntity({
    @Default(false) bool hasActiveSubscription,

    /// The subscription existed once and has ended.
    @Default(false) bool hasPastSubscription,
    @Default(0) int tipCount,

    /// Where the user manages or cancels the subscription.
    String? managementUrl,
  }) = _SupporterStatusEntity;

  SupporterLevel get level {
    if (hasActiveSubscription) return SupporterLevel.activeSupporter;
    if (tipCount > 0 || hasPastSubscription) return SupporterLevel.pastSupporter;
    return SupporterLevel.none;
  }
}
