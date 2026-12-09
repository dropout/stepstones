import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

extension SupportProductFromPackage on Package {
  SupportProductEntity toSupportProduct(SupportProductKind kind) => SupportProductEntity(
    id: storeProduct.identifier,
    kind: kind,
    priceLabel: storeProduct.priceString,
    price: storeProduct.price,
  );
}
