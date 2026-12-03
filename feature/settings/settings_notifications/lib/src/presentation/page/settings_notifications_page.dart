import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:settings_notifications/src/l10n/settings_notifications_l10n.dart';
import 'package:settings_notifications/src/presentation/bloc/settings_notifications_bloc.dart';

/// Key of the page's scrolling body, for tests.
const indexBodyKey = ValueKey<String>('settings_notifications.body');

/// The settings index: provides the bloc and nothing else (Tide).
class SettingsNotificationsPage extends StatelessWidget {
  /// The settings index.
  const SettingsNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<SettingsNotificationsBloc>(),
    child: const _SettingsNotificationsPageContent(),
  );
}

class _SettingsNotificationsPageContent extends StatelessWidget {
  const _SettingsNotificationsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SettingsNotificationsL10n.of(context);
    final bloc = context.read<SettingsNotificationsBloc>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.settingsNotificationsTitle,
      ),
      body: ListView(
        key: indexBodyKey,
        children: [
          ListTile(
            key: ValueKey('settings_notifications.newIssues'),
            title: Text(l10n.settingsNotificationsRowNewIssues),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsNotificationsOpenNewIssues()),
          ),
          ListTile(
            key: ValueKey('settings_notifications.events'),
            title: Text(l10n.settingsNotificationsRowEvents),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsNotificationsOpenEvents()),
          ),
          ListTile(
            key: ValueKey('settings_notifications.quietHours'),
            title: Text(l10n.settingsNotificationsRowQuietHours),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const SettingsNotificationsOpenQuietHours()),
          ),
        ],
      ),
    );
  }
}
