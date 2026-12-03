// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_menu/src/l10n/developer_menu_l10n.dart';
import 'package:flutter/material.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';

/// The screen's spacing under the app's density (ADR-0013): `Compact` sets
/// `ThemeData.visualDensity` to `VisualDensity.compact`, and every gap of
/// this screen tightens with it.
extension DeveloperMenuSpacing on BuildContext {
  /// Whether the app runs at a compact density.
  bool get isCompact => Theme.of(this).visualDensity == VisualDensity.compact;

  /// The gap between two sections of the screen.
  double get sectionGap => isCompact ? McSpacing.md : McSpacing.xl;

  /// The gap between a section's header and its rows.
  double get headerGap => isCompact ? McSpacing.xs : McSpacing.sm;

  /// The feature's strings.
  DeveloperMenuL10n get settingsL10n => DeveloperMenuL10n.of(this);
}
