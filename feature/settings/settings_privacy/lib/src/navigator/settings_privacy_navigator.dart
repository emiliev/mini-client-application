// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

/// What settings_privacy needs from outside.
abstract interface class SettingsPrivacyNavigator {
  /// Leaves the feature: open consent.
  void openConsent();

  /// Leaves the feature: open export.
  void openExport();

  /// Leaves the feature: open deletion.
  void openDeletion();
}
