part of 'developer_menu_bloc.dart';

/// What the settings index asks for.
sealed class DeveloperMenuEvent {
  /// What the settings index asks for.
  const DeveloperMenuEvent();
}

/// The `latency` row was tapped.
final class DeveloperMenuOpenLatency extends DeveloperMenuEvent {
  /// The `latency` row was tapped.
  const DeveloperMenuOpenLatency();
}

/// The `failures` row was tapped.
final class DeveloperMenuOpenFailures extends DeveloperMenuEvent {
  /// The `failures` row was tapped.
  const DeveloperMenuOpenFailures();
}

/// The `scenarios` row was tapped.
final class DeveloperMenuOpenScenarios extends DeveloperMenuEvent {
  /// The `scenarios` row was tapped.
  const DeveloperMenuOpenScenarios();
}
