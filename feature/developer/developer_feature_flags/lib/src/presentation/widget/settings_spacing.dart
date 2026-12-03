// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_feature_flags/src/l10n/developer_feature_flags_l10n.dart';
import 'package:flutter/material.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';

/// The screen's spacing under the app's density (ADR-0013): `Compact` sets
/// `ThemeData.visualDensity` to `VisualDensity.compact`, and every gap of
/// this screen tightens with it.
extension DeveloperFeatureFlagsSpacing on BuildContext {
  /// Whether the app runs at a compact density.
  bool get isCompact => Theme.of(this).visualDensity == VisualDensity.compact;

  /// The gap between two sections of the screen.
  double get sectionGap => isCompact ? McSpacing.md : McSpacing.xl;

  /// The gap between a section's header and its rows.
  double get headerGap => isCompact ? McSpacing.xs : McSpacing.sm;

  /// The feature's strings.
  DeveloperFeatureFlagsL10n get settingsL10n =>
      DeveloperFeatureFlagsL10n.of(this);
}
