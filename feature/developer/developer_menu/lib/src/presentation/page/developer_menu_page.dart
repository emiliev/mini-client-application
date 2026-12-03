import 'package:developer_menu/src/l10n/developer_menu_l10n.dart';
import 'package:developer_menu/src/presentation/bloc/developer_menu_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const indexBodyKey = ValueKey<String>('developer_menu.body');

/// The settings index: provides the bloc and nothing else (Tide).
class DeveloperMenuPage extends StatelessWidget {
  /// The settings index.
  const DeveloperMenuPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<DeveloperMenuBloc>(),
    child: const _DeveloperMenuPageContent(),
  );
}

class _DeveloperMenuPageContent extends StatelessWidget {
  const _DeveloperMenuPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DeveloperMenuL10n.of(context);
    final bloc = context.read<DeveloperMenuBloc>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.developerMenuTitle,
      ),
      body: ListView(
        key: indexBodyKey,
        children: [
          ListTile(
            key: ValueKey('developer_menu.latency'),
            title: Text(l10n.developerMenuRowLatency),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const DeveloperMenuOpenLatency()),
          ),
          ListTile(
            key: ValueKey('developer_menu.failures'),
            title: Text(l10n.developerMenuRowFailures),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const DeveloperMenuOpenFailures()),
          ),
          ListTile(
            key: ValueKey('developer_menu.scenarios'),
            title: Text(l10n.developerMenuRowScenarios),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const DeveloperMenuOpenScenarios()),
          ),
        ],
      ),
    );
  }
}
