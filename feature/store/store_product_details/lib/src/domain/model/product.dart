import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_product_details/src/domain/model/product_id.dart';

part 'product.freezed.dart';

/// A product as this page shows it.
@freezed
abstract class Product with _$Product {
  const factory Product({
    required ProductId id,
    required String name,
    required int price,
    required int stock,
    required bool digital,
  }) = _Product;
}
