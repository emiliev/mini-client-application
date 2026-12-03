import 'package:comics_filter_picker/src/domain/model/filter_id.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// The server's answer to a write as a value, never an exception. Stateless
/// (Tide): what the form shows lives in the bloc and the flow state.
///
/// A write the backend refuses is an `ApiClientError` whose `code` and
/// `parameter` come from the error body (`mc_api_errors`), so the form can
/// show it under the field it names.
@injectable
class ComicsFilterPickerRepository {
  const ComicsFilterPickerRepository(this._dio);

  final Dio _dio;

  /// Sends [body] and answers the new item's id.
  ///
  /// Every write is pinned to the session [epoch] the caller checked
  /// (T-0050): if the session changed before the request was sent, nothing
  /// is sent and the answer is `ApiUnauthorized`, so nothing is written
  /// under another user's bearer.
  Future<Result<FilterId, ApiFailure>> create(
    Map<String, Object?> body, {
    required int epoch,
  }) => apiCall(() async {
    final response = await _dio.post<Map<String, dynamic>>(
      'v1/me/comic-filters',
      data: body,
      options: Options(extra: authPinned(epoch)),
    );
    return FilterId(response.data!['id'] as String);
  });
}
