// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:comics_release_calendar/src/domain/model/release_dto.dart';
import 'package:comics_release_calendar/src/domain/model/release_id.dart';
import 'package:comics_release_calendar/src/domain/model/release_mapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_fixtures_comics/mc_fixtures_comics.dart';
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
  group('ReleaseDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/releases', {
        'offset': 0,
        'limit': 24,
      }, const ReleasesMockDomain());
      final page = ApiPage<ReleaseDto>.fromJson(
        body,
        (json) => ReleaseDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the title and the image', () async {
      final body = await _get('/v1/releases', {
        'offset': 0,
        'limit': 24,
      }, const ReleasesMockDomain());
      final dto = ReleaseDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, ReleaseId(dto.id));
      expect(item.title, isNotEmpty);
      expect(item.banner, isA<ApiImage>());
    });
  });
}
