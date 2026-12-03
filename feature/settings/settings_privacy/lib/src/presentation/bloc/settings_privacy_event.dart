part of 'settings_privacy_bloc.dart';

/// What the settings index asks for.
sealed class SettingsPrivacyEvent {
  /// What the settings index asks for.
  const SettingsPrivacyEvent();
}

/// The `consent` row was tapped.
final class SettingsPrivacyOpenConsent extends SettingsPrivacyEvent {
  /// The `consent` row was tapped.
  const SettingsPrivacyOpenConsent();
}

/// The `export` row was tapped.
final class SettingsPrivacyOpenExport extends SettingsPrivacyEvent {
  /// The `export` row was tapped.
  const SettingsPrivacyOpenExport();
}

/// The `deletion` row was tapped.
final class SettingsPrivacyOpenDeletion extends SettingsPrivacyEvent {
  /// The `deletion` row was tapped.
  const SettingsPrivacyOpenDeletion();
}
