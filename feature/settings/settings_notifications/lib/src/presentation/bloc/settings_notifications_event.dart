part of 'settings_notifications_bloc.dart';

/// What the settings index asks for.
sealed class SettingsNotificationsEvent {
  /// What the settings index asks for.
  const SettingsNotificationsEvent();
}

/// The `newIssues` row was tapped.
final class SettingsNotificationsOpenNewIssues
    extends SettingsNotificationsEvent {
  /// The `newIssues` row was tapped.
  const SettingsNotificationsOpenNewIssues();
}

/// The `events` row was tapped.
final class SettingsNotificationsOpenEvents extends SettingsNotificationsEvent {
  /// The `events` row was tapped.
  const SettingsNotificationsOpenEvents();
}

/// The `quietHours` row was tapped.
final class SettingsNotificationsOpenQuietHours
    extends SettingsNotificationsEvent {
  /// The `quietHours` row was tapped.
  const SettingsNotificationsOpenQuietHours();
}
