import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_appearance/mc_appearance.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:settings_accessibility/src/l10n/settings_accessibility_l10n.dart';
import 'package:settings_accessibility/src/presentation/bloc/settings_accessibility_bloc.dart';

/// Key of the page's scrolling body, for tests.
const choicesBodyKey = ValueKey<String>('settings_accessibility.body');

/// The settings page: provides the bloc and nothing else (Tide).
class SettingsAccessibilityPage extends StatelessWidget {
  /// The settings page.
  const SettingsAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) =>
        c.di<SettingsAccessibilityBloc>()
          ..add(const SettingsAccessibilityLoad()),
    child: const _SettingsAccessibilityPageContent(),
  );
}

class _SettingsAccessibilityPageContent extends StatelessWidget {
  const _SettingsAccessibilityPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SettingsAccessibilityL10n.of(context);
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.settingsAccessibilityTitle,
      ),
      body: BlocBuilder<SettingsAccessibilityBloc, SettingsAccessibilityState>(
        builder: (context, state) => switch (state) {
          SettingsAccessibilityLoading() => const McLoading(),
          SettingsAccessibilityReady(:final preferences) => _Choices(
            preferences: preferences,
          ),
        },
      ),
    );
  }
}

class _Choices extends StatelessWidget {
  const _Choices({required this.preferences});

  final AppearancePreferences preferences;

  @override
  Widget build(BuildContext context) {
    final l10n = SettingsAccessibilityL10n.of(context);
    final bloc = context.read<SettingsAccessibilityBloc>();
    return ListView(
      key: choicesBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.settingsAccessibilityDensityHeader),
        Wrap(
          spacing: 8,
          children: [
            for (final value in AppearanceDensity.values)
              ChoiceChip(
                key: ValueKey('settings_accessibility.density.${value.wire}'),
                label: Text(switch (value) {
                  AppearanceDensity.comfortable =>
                    l10n.settingsAccessibilityDensityComfortable,
                  AppearanceDensity.compact =>
                    l10n.settingsAccessibilityDensityCompact,
                }),
                selected: preferences.density == value,
                onSelected: (_) =>
                    bloc.add(SettingsAccessibilitySetDensity(value)),
              ),
          ],
        ),
        SwitchListTile.adaptive(
          key: const ValueKey('settings_accessibility.reduce_motion'),
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.settingsAccessibilityReduceMotion),
          value: preferences.reduceMotion,
          onChanged: (on) =>
              bloc.add(SettingsAccessibilitySetReduceMotion(on: on)),
        ),
      ],
    );
  }
}
