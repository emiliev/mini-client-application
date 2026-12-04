// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:notifications_inbox/src/domain/api/notifications_inbox_api.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/domain/model/alert_mapper.dart';
import 'package:notifications_inbox/src/domain/model/alerts_query.dart';

/// Pages of alerts as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class NotificationsInboxRepository {
  const NotificationsInboxRepository(this._api);

  final NotificationsInboxApi _api;

  Future<Result<Page<Alert>, ApiFailure>> fetchPage(AlertsQuery q) => apiCall(
    () async => (await _api.getAlerts(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
