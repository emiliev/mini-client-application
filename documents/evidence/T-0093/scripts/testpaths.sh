#!/bin/bash
# T-0093: commits touching the test rules, runners and launchers between our pins and the target.
cd /tmp/mc-T-0093-upstream/ai_rules_dart || exit 1
OD=54e90085534562902d88a02af0ce07f019740198; OF=9330ed6eb02f9671da6d0de656fd20d92e2eb858
DC=5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f; FC=234c191a826d3967808f4d3dad2a745d0ca479a6
echo "## rules_dart test rules, runner, launcher, transitions"
git ls-tree -r --name-only "$DC" rules_dart/dart | grep -E 'dart_test|test_runner|launcher|transition|runfiles' | grep -v -E '/tests?/' | head -40 > /tmp/mc-T-0093-upstream/dart-test-files.txt
cat /tmp/mc-T-0093-upstream/dart-test-files.txt
echo
git log --no-merges --format='%h %ad %s' --date=short "$OD..$DC" -- $(cat /tmp/mc-T-0093-upstream/dart-test-files.txt)
echo
echo "## rules_flutter test rules, tester, transitions"
git ls-tree -r --name-only "$FC" rules_flutter/flutter | grep -E 'flutter_test|tester|transition|test_runner' | grep -v -E '/tests?/' | head -40 > /tmp/mc-T-0093-upstream/flutter-test-files.txt
cat /tmp/mc-T-0093-upstream/flutter-test-files.txt
echo
git log --no-merges --format='%h %ad %s' --date=short "$OF..$FC" -- $(cat /tmp/mc-T-0093-upstream/flutter-test-files.txt)
echo
echo "## module kernels (dart_kernel.bzl, flutter_kernel_module.bzl, kernel_link)"
git log --no-merges --format='%h %ad %s' --date=short "$OD..$DC" -- rules_dart/dart/private/dart_kernel.bzl rules_dart/dart/private/kernel_link.bzl 2>/dev/null
git log --no-merges --format='%h %ad %s' --date=short "$OF..$FC" -- rules_flutter/flutter/private/flutter_kernel_module.bzl 2>/dev/null
echo
echo "## new build settings / flags under //dart and //flutter (BUILD files)"
git diff "$OD" "$DC" -- rules_dart/dart/BUILD.bazel | grep -E '^\+.*(bool_flag|string_flag|int_flag|name = )' | head -30
git diff "$OF" "$FC" -- rules_flutter/flutter/BUILD.bazel | grep -E '^\+.*(bool_flag|string_flag|int_flag|name = )' | head -30
