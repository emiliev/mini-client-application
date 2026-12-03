// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:profile_avatar_picker/src/di/di_initializer.dart';
import 'package:profile_avatar_picker/src/di/flow_scope.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_id.dart';
import 'package:profile_avatar_picker/src/flow/profile_avatar_picker_flow_state.dart';
import 'package:profile_avatar_picker/src/l10n/profile_avatar_picker_l10n.dart';
import 'package:profile_avatar_picker/src/navigator/profile_avatar_picker_navigator.dart';
import 'package:profile_avatar_picker/src/presentation/page/avatar_details_page.dart';

/// The feature's only entry point (R4): one avatar's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [avatarId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [avatarId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class ProfileAvatarPickerFlow extends StatelessWidget {
  const ProfileAvatarPickerFlow({
    required this.navigator,
    required this.avatarId,
    super.key,
  });

  final ProfileAvatarPickerNavigator navigator;

  /// The avatar to show.
  final AvatarId avatarId;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<ProfileAvatarPickerFlowState>(
        key: ValueKey(avatarId),
        flowInitializer: const ProfileAvatarPickerDIInitializer(),
        rootImports: profileAvatarPickerRootImports,
        provide: (scope) =>
            scope.registerSingleton<ProfileAvatarPickerNavigator>(navigator),
        localizationsDelegates: const [ProfileAvatarPickerL10n.delegate],
        state: ProfileAvatarPickerFlowState(avatarId: avatarId),
        onGeneratePages: (state) => [
          McFlowPage(
            name: 'details',
            arguments: state.avatarId,
            child: const AvatarDetailsPage(),
          ),
        ],
      );
}
