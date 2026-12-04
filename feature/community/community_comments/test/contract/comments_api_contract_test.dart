// Contract tests are the one place a feature test reaches `src/` (R7).
import 'package:community_comments/src/domain/model/comment_dto.dart';
import 'package:community_comments/src/domain/model/comment_id.dart';
import 'package:community_comments/src/domain/model/comment_mapper.dart';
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
  group('CommentDto against the fixture JSON', () {
    test('every served item round-trips byte for byte', () async {
      final body = await _get('/v1/comments', {
        'offset': 0,
        'limit': 20,
      }, const CommentsMockDomain());
      final page = ApiPage<CommentDto>.fromJson(
        body,
        (json) => CommentDto.fromJson(json! as Map<String, dynamic>),
      );

      expect(page.results, isNotEmpty);
      expect(
        canonicalJson([for (final dto in page.results) dto.toJson()]),
        canonicalJson(body['results']),
      );
    });

    test('the mapper keeps the id, the line and the image', () async {
      final body = await _get('/v1/comments', {
        'offset': 0,
        'limit': 20,
      }, const CommentsMockDomain());
      final dto = CommentDto.fromJson(
        (body['results'] as List<Object?>).first! as Map<String, dynamic>,
      );
      final item = dto.toDomain();

      expect(item.id, CommentId(dto.id));
      expect(item.line, isNotEmpty);
      expect(item.avatar, isA<ApiImage>());
    });
  });
}
