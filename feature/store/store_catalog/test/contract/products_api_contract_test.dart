// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_fixtures_commerce/mc_fixtures_commerce.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';
import 'package:store_catalog/src/domain/model/product_dto.dart';
import 'package:store_catalog/src/domain/model/product_id.dart';
import 'package:store_catalog/src/domain/model/product_mapper.dart';

Future<Map<String, dynamic>> _get(
  String path,
  Map<String, Object> query,
  MockDomain domain,
) async {
  final dio = MockBackend(domains: [domain]).createDio();
  final response = await dio.get<Map<String, dynamic>>(
    path,
    queryParameters: query,
  );
  return response.data!;
}

void main() {
  group('ProductDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/products', {
        'offset': 0,
        'limit': 20,
      }, const ProductsMockDomain());
      final page = ApiPage<ProductDto>.fromJson(
        body,
        (json) => ProductDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the name and the image', () async {
      final body = await _get('/v1/products', {
        'offset': 0,
        'limit': 20,
      }, const ProductsMockDomain());
      final dto = ProductDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, ProductId(dto.id));
      expect(item.name, isNotEmpty);
      expect(item.cover, isA<ApiImage>());
    });
  });
}
