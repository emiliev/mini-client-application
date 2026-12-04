// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

/// What notifications_details needs from outside.
abstract interface class NotificationsDetailsNavigator {
  /// The favourite needs a signed-in user. Completes with true once someone
  /// signed in, false when the user backed out. The feature does not know
  /// how signing in works; the app decides (a sheet, a route).
  Future<bool> requestSignIn();
}
