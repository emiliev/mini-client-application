import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:settings_language/src/l10n/settings_language_l10n.dart';
import 'package:settings_language/src/presentation/bloc/settings_language_bloc.dart';

/// Key of the page's scrolling body, for tests.
const indexBodyKey = ValueKey<String>('settings_language.body');

/// The settings index: provides the bloc and nothing else (Tide).
class SettingsLanguagePage extends StatelessWidget {
  /// The settings index.
  const SettingsLanguagePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<SettingsLanguageBloc>(),
    child: const _SettingsLanguagePageContent(),
  );
}

class _SettingsLanguagePageContent extends StatelessWidget {
  const _SettingsLanguagePageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SettingsLanguageL10n.of(context);
    final bloc = context.read<SettingsLanguageBloc>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.settingsLanguageTitle,
      ),
      body: ListView(
        key: indexBodyKey,
        children: [
          ListTile(
            key: ValueKey('settings_language.english'),
            title: Text(l10n.settingsLanguageRowEnglish),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsLanguageOpenEnglish()),
          ),
          ListTile(
            key: ValueKey('settings_language.german'),
            title: Text(l10n.settingsLanguageRowGerman),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsLanguageOpenGerman()),
          ),
        ],
      ),
    );
  }
}
