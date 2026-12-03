// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:developer_network_inspector/src/domain/model/request_dto.dart';
import 'package:developer_network_inspector/src/domain/model/request_id.dart';
import 'package:developer_network_inspector/src/domain/model/request_mapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_fixtures_platform/mc_fixtures_platform.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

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
  group('RequestDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/requests', {
        'offset': 0,
        'limit': 24,
      }, const RequestsMockDomain());
      final page = ApiPage<RequestDto>.fromJson(
        body,
        (json) => RequestDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the name and the image', () async {
      final body = await _get('/v1/requests', {
        'offset': 0,
        'limit': 24,
      }, const RequestsMockDomain());
      final dto = RequestDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, RequestId(dto.id));
      expect(item.name, isNotEmpty);
      expect(item.icon, isA<ApiImage>());
    });
  });
}
