part of 'developer_feature_flags_bloc.dart';

/// What the settings index asks for.
sealed class DeveloperFeatureFlagsEvent {
  /// What the settings index asks for.
  const DeveloperFeatureFlagsEvent();
}

/// The `remote` row was tapped.
final class DeveloperFeatureFlagsOpenRemote extends DeveloperFeatureFlagsEvent {
  /// The `remote` row was tapped.
  const DeveloperFeatureFlagsOpenRemote();
}

/// The `overrides` row was tapped.
final class DeveloperFeatureFlagsOpenOverrides
    extends DeveloperFeatureFlagsEvent {
  /// The `overrides` row was tapped.
  const DeveloperFeatureFlagsOpenOverrides();
}
