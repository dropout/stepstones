import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'support_product_entity.freezed.dart';

/// A tip or subscription the store sells, priced for the user's storefront.
@freezed
abstract class SupportProductEntity with _$SupportProductEntity {
  const SupportProductEntity._();

  const factory SupportProductEntity({
    required String id,
    required SupportProductKind kind,

    /// Formatted by the store in the storefront's currency, e.g. "€4.99".
    required String priceLabel,
    required double price,
  }) = _SupportProductEntity;
}
