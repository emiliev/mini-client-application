/// Test harness for sociable feature tests (plan 05 §1.2). Test-only.
///
/// T-0094 OPT 3: every library here is its own Bazel target (`:session`,
/// `:init_flow`, ...), so a test depends on the ones it imports and an edit to
/// one re-runs only their importers. This barrel exports them all, for code
/// that wants everything; tests import the libraries they use
/// (`mcgen split-imports` rewrites a barrel import into them).
library;

export 'package:mc_test_utils/backend_harness.dart';
export 'package:mc_test_utils/fixture_assets.dart';
export 'package:mc_test_utils/fonts.dart';
export 'package:mc_test_utils/golden.dart';
export 'package:mc_test_utils/init_flow.dart';
export 'package:mc_test_utils/mocks.dart';
export 'package:mc_test_utils/session.dart';
export 'package:mc_test_utils/test_container.dart';
export 'package:mc_test_utils/test_flags.dart';
