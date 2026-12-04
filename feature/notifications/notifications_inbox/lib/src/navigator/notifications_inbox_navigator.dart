// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:notifications_inbox/src/domain/model/alert_id.dart';

/// What notifications_inbox needs from outside.
abstract interface class NotificationsInboxNavigator {
  /// Leaves the feature: open alert.
  void openAlert(AlertId id);
}
