// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:events_chronology/src/domain/model/event_dto.dart';
import 'package:events_chronology/src/domain/model/event_id.dart';
import 'package:events_chronology/src/domain/model/event_mapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_fixtures_events/mc_fixtures_events.dart';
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
  group('EventDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/events', {
        'offset': 0,
        'limit': 24,
      }, const EventsMockDomain());
      final page = ApiPage<EventDto>.fromJson(
        body,
        (json) => EventDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the name and the image', () async {
      final body = await _get('/v1/events', {
        'offset': 0,
        'limit': 24,
      }, const EventsMockDomain());
      final dto = EventDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, EventId(dto.id));
      expect(item.name, isNotEmpty);
      expect(item.banner, isA<ApiImage>());
    });
  });
}
