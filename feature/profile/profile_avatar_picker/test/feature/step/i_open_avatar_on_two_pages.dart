// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:profile_avatar_picker/profile_avatar_picker.dart';

import '../util/profile_avatar_picker_env.dart';

/// Usage: I open avatar {520029} on two pages
///
/// Two flows of the same avatar, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenAvatarOnTwoPages(WidgetTester tester, int id) async {
  await ensureAvatarsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: avatarPageKey(n),
      child: ProfileAvatarPickerFlow(
        navigator: avatarsNavigator(),
        avatarId: AvatarId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => avatarsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
