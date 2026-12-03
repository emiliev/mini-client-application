part of 'settings_accessibility_bloc.dart';

/// The settings page's state.
sealed class SettingsAccessibilityState {
  /// The settings page's state.
  const SettingsAccessibilityState();
}

/// Before the page has read the appearance.
final class SettingsAccessibilityLoading extends SettingsAccessibilityState {
  /// Before the page has read the appearance.
  const SettingsAccessibilityLoading();
}

/// The preferences in use.
final class SettingsAccessibilityReady extends SettingsAccessibilityState {
  /// The preferences in use.
  const SettingsAccessibilityReady(this.preferences);

  /// What the user chose, app-wide.
  final AppearancePreferences preferences;
}
