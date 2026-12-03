import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:settings_privacy/src/l10n/settings_privacy_l10n.dart';
import 'package:settings_privacy/src/presentation/bloc/settings_privacy_bloc.dart';

/// Key of the page's scrolling body, for tests.
const indexBodyKey = ValueKey<String>('settings_privacy.body');

/// The settings index: provides the bloc and nothing else (Tide).
class SettingsPrivacyPage extends StatelessWidget {
  /// The settings index.
  const SettingsPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<SettingsPrivacyBloc>(),
    child: const _SettingsPrivacyPageContent(),
  );
}

class _SettingsPrivacyPageContent extends StatelessWidget {
  const _SettingsPrivacyPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SettingsPrivacyL10n.of(context);
    final bloc = context.read<SettingsPrivacyBloc>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.settingsPrivacyTitle,
      ),
      body: ListView(
        key: indexBodyKey,
        children: [
          ListTile(
            key: ValueKey('settings_privacy.consent'),
            title: Text(l10n.settingsPrivacyRowConsent),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsPrivacyOpenConsent()),
          ),
          ListTile(
            key: ValueKey('settings_privacy.export'),
            title: Text(l10n.settingsPrivacyRowExport),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsPrivacyOpenExport()),
          ),
          ListTile(
            key: ValueKey('settings_privacy.deletion'),
            title: Text(l10n.settingsPrivacyRowDeletion),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsPrivacyOpenDeletion()),
          ),
        ],
      ),
    );
  }
}
