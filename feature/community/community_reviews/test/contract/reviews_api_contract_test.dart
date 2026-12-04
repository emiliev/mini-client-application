// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:community_reviews/src/domain/model/review_dto.dart';
import 'package:community_reviews/src/domain/model/review_id.dart';
import 'package:community_reviews/src/domain/model/review_mapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_fixtures_community/mc_fixtures_community.dart';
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
  group('ReviewDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/reviews', {
        'offset': 0,
        'limit': 20,
      }, const ReviewsMockDomain());
      final page = ApiPage<ReviewDto>.fromJson(
        body,
        (json) => ReviewDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the headline and the image', () async {
      final body = await _get('/v1/reviews', {
        'offset': 0,
        'limit': 20,
      }, const ReviewsMockDomain());
      final dto = ReviewDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, ReviewId(dto.id));
      expect(item.headline, isNotEmpty);
      expect(item.avatar, isA<ApiImage>());
    });
  });
}
