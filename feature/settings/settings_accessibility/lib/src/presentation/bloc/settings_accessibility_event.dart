part of 'settings_accessibility_bloc.dart';

/// What the settings page asks for.
sealed class SettingsAccessibilityEvent {
  /// What the settings page asks for.
  const SettingsAccessibilityEvent();
}

/// The page opened: show the appearance and follow it.
final class SettingsAccessibilityLoad extends SettingsAccessibilityEvent {
  /// The page opened.
  const SettingsAccessibilityLoad();
}

/// Internal: the appearance changed (a change, a sync, a session).
final class SettingsAccessibilityChanged extends SettingsAccessibilityEvent {
  /// The appearance changed.
  const SettingsAccessibilityChanged();
}

/// A density was chosen.
final class SettingsAccessibilitySetDensity extends SettingsAccessibilityEvent {
  /// A density was chosen.
  const SettingsAccessibilitySetDensity(this.density);

  /// The chosen density.
  final AppearanceDensity density;
}

/// Reduce motion was switched on or off.
final class SettingsAccessibilitySetReduceMotion
    extends SettingsAccessibilityEvent {
  /// Reduce motion was switched.
  const SettingsAccessibilitySetReduceMotion({required this.on});

  /// Whether it is on.
  final bool on;
}
