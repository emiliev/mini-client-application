import 'package:developer_feature_flags/src/l10n/developer_feature_flags_l10n.dart';
import 'package:developer_feature_flags/src/presentation/bloc/developer_feature_flags_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const indexBodyKey = ValueKey<String>('developer_feature_flags.body');

/// The settings index: provides the bloc and nothing else (Tide).
class DeveloperFeatureFlagsPage extends StatelessWidget {
  /// The settings index.
  const DeveloperFeatureFlagsPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    // The only DI lookup in UI code (R17).
    create: (c) => c.di<DeveloperFeatureFlagsBloc>(),
    child: const _DeveloperFeatureFlagsPageContent(),
  );
}

class _DeveloperFeatureFlagsPageContent extends StatelessWidget {
  const _DeveloperFeatureFlagsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DeveloperFeatureFlagsL10n.of(context);
    final bloc = context.read<DeveloperFeatureFlagsBloc>();
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.developerFeatureFlagsTitle,
      ),
      body: ListView(
        key: indexBodyKey,
        children: [
          ListTile(
            key: ValueKey('developer_feature_flags.remote'),
            title: Text(l10n.developerFeatureFlagsRowRemote),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const DeveloperFeatureFlagsOpenRemote()),
          ),
          ListTile(
            key: ValueKey('developer_feature_flags.overrides'),
            title: Text(l10n.developerFeatureFlagsRowOverrides),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => bloc.add(const DeveloperFeatureFlagsOpenOverrides()),
          ),
        ],
      ),
    );
  }
}
