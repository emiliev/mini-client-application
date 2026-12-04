import 'package:store_product_details/src/domain/model/product.dart';
import 'package:store_product_details/src/domain/model/product_dto.dart';
import 'package:store_product_details/src/domain/model/product_id.dart';

extension ProductDtoMapper on ProductDto {
  Product toDomain() => Product(
    id: ProductId(id),
    name: name,
    price: price,
    stock: stock,
    digital: digital,
  );
}
